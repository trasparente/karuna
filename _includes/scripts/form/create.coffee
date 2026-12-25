f_1 = $ '#create-form'
f_2 = $ '#add-field-form'

# When both present
if f_1.length and f_2.length then do ->
  edit = null
  # Form 1
  counter = $ '#counter', f_1
  fields_container = $ '#fields', f_1
  # Form 2
  name = $ '#name', f_2
  selector = $ 'select#type', f_2
  container = $ '#add-field-container', f_2
  # Counter validity messages
  counter.on 'input valid', (e) ->
    $(e.target)[0].setCustomValidity ''
  counter.on 'invalid', (e) ->
    $(e.target)[0].setCustomValidity 'Add a Field'

  # Form 1: Destination
  # Reset
  f_1.on 'reset', -> fields_container.empty()
  # Add button
  f_1.on 'click', '#add-field-button', (e) ->
    edit = null
    $(e.target).blur()
    f_2.trigger 'reset'
    selector.trigger 'input'
    return
  # Edit field
  f_1.on 'click', '#fields [data-input]', (e) ->
    el = $ e.currentTarget
    # Govern .editing
    $('.editing', f_1).removeClass 'editing'
    el.addClass 'editing'
    # Get json script and id
    edit = el.data 'content'
    # Form 2: Set field name and validate
    f_2.trigger 'reset'
    name.val el.attr 'data-id'
    name.trigger 'input'
    # Set type and refresh
    selector.val edit['type']
    selector.trigger 'input'
    $("#add-field-popover")[0].showPopover()
    return # End edit field

  # Search file if file_url changes to valid
  f_1.on 'input', '#file_url', (e) ->
    el = $ e.target
    if el.is(':valid')
      # Check file
      checkFile("_data/#{ el.val() }")
        .done (data) ->
          f_1.addClass('file-found').removeClass 'file-not-found file-changed'
          content = atob data.content
          unless el.val().endsWith '.json'
            content = jsyaml.load content
          $('[name="load-file"]', f_1).data 'content', content
          return
        .fail () -> f_1.removeClass('file-found file-changed').addClass 'file-not-found'
    el.blur()
    return

  # Load existing file
  f_1.on 'click', '[name="load-file"]', (e) ->
    el =$ e.target
    el.blur()
    # Reset
    counter[0].value = 0
    fields_container.empty()
    # Get content, loop and create Tags
    content = el.data 'content'
    for id, attributes of content
      createField id, attributes
    # Reset and refresh
    edit = false
    f_2.trigger 'reset'
    return # End Load File

  # Submit
  f_1.on 'submit', ->
    $('#counter', f_1).trigger 'input'
    file_url = '_data/' + $('#file_url', f_1).val()
    content = {}
    # Assemble object
    $('#fields [data-input]', f_1).each ->
      div_input = $ @
      content[div_input.attr('data-id')] = div_input.data 'content'
      return
    # Encode json/yaml
    unless file_url.endsWith '.json'
      content = jsyaml.dump content
    checkFile(file_url)
      .done (data) -> saveFile file_url, content, data
      .fail (request) -> if request.status is 404 then saveFile file_url, content
    return

  # Source Form
  # Validate NAME field for duplicates in destination
  # It's vital to set the message to an empty string if there are no errors.
  f_2.on 'input', '#name', (e) ->
    el = $ e.target
    if $("[data-id='#{el.val()}']:not(.editing)", fields_container).length
      el[0].setCustomValidity 'Duplicate field name'
    else el[0].setCustomValidity ''
    return # End validation id=name

  # Type Change Event
  f_2.on 'input', 'select#type', (e) ->
    type = $(e.target).val()
    template = $ $("#field-#{type}").clone().prop 'content'
    # Populate fields
    for p of edit
      found = $ "##{p}", template
      if found.length
        if found.attr('type') in ['checkbox', 'radio'] and edit[p] is 'on'
          found.attr 'checked', true
        else found.val edit[p]
    container.empty().append template
    return # End change

  # Submit Event
  f_2.on 'submit', ->
    id = name.val()
    attributes = {}
    partial = []
    # Serialize and loop
    serie = f_2.serialize().split('&').filter (e) ->
      split = e.split '='
      if split[1] and split[0] != 'name'
        attributes[split[0]] = decodeURIComponent String split[1]
        partial.push e.replace '=', ': '
      return split[1]
    createField id, attributes
    # Reset and Close
    f_2.parent('[popover]')[0].hidePopover()
    return # End form submit

  # Create fields elements
  createField = (id, attributes) ->
    partial = []
    for prop, val of attributes
      partial.push "#{ prop }: #{ val }"
    # Prepare elements
    span = $ "<span class='description'>#{ partial.join ', ' }</span>"
    label = $ "<label for='#{ id }'>#{ id }</label>"
    data_div = $ "<div data-input='#{ attributes.type }' data-id='#{ id }'></div>"
    data_div.data 'content', attributes
    insertion = data_div.append [label, span]
    # Append to Destination
    duplicate = $ "[data-id='#{id}']", fields_container
    if duplicate.length
      insertion.insertAfter duplicate
      duplicate.remove()
    else
      fields_container.append insertion
      # Increment counter
      enne = Number(counter.val()) + 1
      counter[0].value = enne
      # No: counter.attr 'value', enne
      counter.trigger 'input'
    return # End createField(id, attributes)

  return # End both forms present