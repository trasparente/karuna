---
---
doc = $ document
body = $ 'body'
nwo = '{{ site.github.repository_nwo }}'
github_repo_url = "{{ site.github.api_url }}/repos/#{ nwo }"
token = atob localStorage.getItem nwo
if token isnt atob(null) then body.addClass 'token'

# $('a.prevent').on 'click', (e) -> e.preventDefault()
doc.on 'submit', 'form.prevent', (e) -> e.preventDefault()

# AJAX PREFILTER
# Handle options before request
$.ajaxPrefilter (options, ajaxOptions, request) ->
  options.cache = false
  if options.url.startsWith '{{ site.github.api_url }}'
    request.setRequestHeader 'Accept', 'application/vnd.github.v3+json'
    # Add GitHub token
    # if localStorage.getItem nwo
    #   request.setRequestHeader 'Authorization', "token #{local.get 'token'}"
  return # ajaxPrefilter

{% include scripts/token.coffee %}
{% include scripts/popover.coffee %}
{% include scripts/time.coffee %}
{% include scripts/form/basic.coffee %}
{% include scripts/form/create.coffee %}