# TOAST close and open
# toast(@string, @class)
@toast = (string, classi = '') ->
  div = $ "<div class='#{ classi } toast'>#{ string }</div>"
  now = (new Date()).toISOString()
  timer = $ '<time/>', {datetime: now, text: now}
  $('#toast-container').append div.append timer
  time_relative timer
  return
# Remove .toast div (e.currentTarget)
doc.on 'click', '#toast-container div', (e) -> $(e.currentTarget).remove()

# Link open Popover
# popovertarget='id'
doc.on "click", 'a[popovertarget]', ->
  id = $(@).attr 'popovertarget'
  $("##{ id }")[0].showPopover()
  return