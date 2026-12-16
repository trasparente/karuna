$('form[data-csv]').on 'submit', ->
  form = $ @
  csv = form.attr 'data-csv'
  csv_url = '_data/' + if csv.endsWith '.csv' then csv else "#{csv}.csv"
  serialized = form.serializeArray()
  header = serialized.map((i) -> i.name).join ','
  row = serialized.map((i) -> i.value).join ','
  file = [header, row].join '\n'
  csvFile csv_url, file, header, row
  return

csvFile = (file_url, file, header, row) -> $.get
  url: contents_url file_url
  # headers: { 'Authorization': "token #{ token }" }
  # arguments: Object, 'error', 'Not Found'
  error: (request, status , error) ->
    if request.status is 404
      saveFile file_url, file
    return
  success: (data) ->
    # Decode old file and split
    # Boolean remove empty elements
    csv_array = Base64.decode data.content
      .split '\n'
      .filter Boolean
    # Update old head
    csv_array[0] = header
    # append row
    csv_array.push row
    new_file = csv_array.join '\n'
    saveFile file_url, new_file, data
    return # End get_csv_file done