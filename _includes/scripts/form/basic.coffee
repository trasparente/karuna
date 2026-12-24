# BASIC FORM
# ----------------------------
$('form').each ->
  form = $ @
  # RESET
  form.on 'reset', ->
    form.addClass 'reset'
      .removeClass 'submit file-found'
    $(':input', form).blur()
    # Default date to today
    $('input[type=date][value=today]', form).attr 'value', (new Date()).toLocaleDateString 'sv'
    return # End reset
  # SUBMIT
  form.on 'submit', ->
    form.addClass 'submit'
      .removeClass 'reset'
    $(':input', form).blur()
    console.log "Submitted #{ form.attr 'id' }", form_to_object form
    return # End Submit
  # CHANGE
  form.on 'change input', ->
    form.removeClass 'submit reset'
    return # End Submit
  # Try preventing autofill
  form.trigger 'reset'
  return # End Forms

# Form to object
form_to_object = (form) ->
  file = {}
  # Loop normal fields
  form.find('input:not([type=radio],[type=submit],[type=reset],[type=button]):visible, select:visible, input[type=checkbox]:checked')
    .each ->
      el = $ @
      # tag = el.prop 'tagName'
      file[el.attr 'name'] = switch el.attr 'type'
        # Number type
        when 'number' then Number el.val()
        when 'checkbox' then true
        # String: All others
        else el.val()
      return # End fields loop
  # Loop radio fields
  form.find('input[type=radio]:checked').each ->
    el = $ @
    name = el.attr 'name'
    file[name] = el.val()
    return # End radio loop

  return file

# Contents url on Github of a file
contents_url = (file_url) -> "#{ github_repo_url }/contents/#{ file_url }"

# checkFile
# -------------------------
checkFile = (file_url) -> $.get
  url: contents_url file_url
  # arguments: Object, 'error', 'Not Found'
  # error: (request, status , error) ->
  #   if request.status is 404
  #     saveFile file_url, content
  #   return # End 404
  # success: (data) ->
  #   saveFile file_url, content, data
  #   return # End Overwrite

saveFile1 = (file_url, content, data) -> $.ajax
  url: contents_url file_url
  # headers: { 'Authorization': "token #{ token }" }
  method: 'PUT'
  data: JSON.stringify $.extend {
    message: "Commit #{ file_url }"
    content: btoa content
  }, if data then {'sha': data.sha} else null
  success: (data) ->
    toast "Saved #{ data.content.path } in #{ data.commit.sha.slice 0, 7 }", 'success'
    body.removeClass('updated').addClass 'behind'
    # if environment isnt 'development' then do get_builds
    return # End save_file
  error: (request, status , error) ->
    toast "Error #{ request.status } #{ request.message }", 'error'
    return