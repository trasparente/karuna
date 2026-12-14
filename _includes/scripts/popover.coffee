# TOAST close and open
# toast(@string, @class)
@toast = (string, classi = '') ->
  div = $ '<div/>', {text: string, class: classi}
  $('#toast-container').append div
  return
# Close toast
doc.on 'click', '#toast-container div', (e) -> $(e.target).remove()

# Link open Popover
# popovertarget='id'
doc.on "click", 'a[popovertarget]', ->
  id = $(@).attr 'popovertarget'
  $("##{ id }")[0].showPopover()
  return