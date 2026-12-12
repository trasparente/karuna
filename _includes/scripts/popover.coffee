# TOAST close and open
# toast(@string, @class)
doc.on 'click', '#toast-container div', (e) -> $(e.target).remove()
toast = (string, classi = '') ->
  div = $ '<div/>', {text: string, class: classi}
  $('#toast-container').append div
  return

# Link open Popover
# popovertarget='id'
doc.on "click", 'a[popovertarget]', ->
  id = $(@).attr 'popovertarget'
  $("##{ id }")[0].showPopover()
  return