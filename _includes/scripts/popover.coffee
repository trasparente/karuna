# TOAST close and open
# toast(@string, @class)
@toast = (string, classi = '') ->
  div = $ '<div/>', {text: string, class: classi}
  now = (new Date()).toISOString()
  timer = $ '<time/>', {datetime: now, text: now}
  $('#toast-container').append div.append timer
  time_relative timer
  return
# Close toast
doc.on 'click', '#toast-container div', (e) -> $(e.target).remove()

# Link open Popover
# popovertarget='id'
doc.on "click", 'a[popovertarget]', ->
  id = $(@).attr 'popovertarget'
  $("##{ id }")[0].showPopover()
  return