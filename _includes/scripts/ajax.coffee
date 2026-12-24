# AJAX PREFILTER
# Handle options before request
$.ajaxPrefilter (options, ajaxOptions, request) ->
  options.cache = false
  if options.url.startsWith '{{ site.github.api_url }}'
    request.setRequestHeader 'Accept', 'application/vnd.github.v3+json'
    # Add GitHub token
    if token then request.setRequestHeader 'Authorization', "token #{ token }"
  return # ajaxPrefilter