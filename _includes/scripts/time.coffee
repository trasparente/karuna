seconds_in =
  year: 3600 * 24 * 365
  quarter: 3600 * 24 * (365/4)
  month: 3600 * 24 * (365/12)
  week: 3600 * 24 * 7
  day: 3600 * 24
  hour: 3600
  minute: 60
  second: 1
# time format
# 2013-12-25 11:12+0200
# %F         %R   %z
time_relative = (el) ->
  date = new Date el.attr 'datetime'
  seconds = Math.abs Math.floor((new Date() - date) / 1000)
  output = [0, 'now']
  for unit, value of seconds_in
    delta = seconds / value
    if (delta > 1)
      output = [Math.floor(delta), unit]
      break
  timeout = switch
    when output[1] in ['second','now'] then seconds_in.second
    when output[1] in ['day','hour','minute'] then seconds_in.minute
    else seconds_in.day
  setTimeout time_relative, timeout * 1000, el
  if output[0] > 1 then output[1] += 's'
  if +date > +new Date then output.unshift 'in'
  else output.push 'ago'
  if 'now' in output then output = ['now']
  el.attr 'title', date.toLocaleString 'se'
  el.text output.join ' '
  return

$('time[datetime]').each ->
  el = $ @
  return time_relative el