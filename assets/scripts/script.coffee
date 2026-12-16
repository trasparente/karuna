---
---
doc = $ document
body = $ 'body'
nwo = '{{ site.github.repository_nwo }}'
github_repo_url = "{{ site.github.api_url }}/repos/#{ nwo }"
doc.on 'submit', 'form.prevent', (e) -> e.preventDefault()

# Token bootstrap
token = atob localStorage.getItem nwo
if token isnt atob(null)
  body.addClass 'token'
else token = null


# AJAX PREFILTER
# Handle options before request
$.ajaxPrefilter (options, ajaxOptions, request) ->
  options.cache = false
  if options.url.startsWith '{{ site.github.api_url }}'
    request.setRequestHeader 'Accept', 'application/vnd.github.v3+json'
    # Add GitHub token
    if token then request.setRequestHeader 'Authorization', "token #{token}"
  return # ajaxPrefilter

{% include scripts/token.coffee %}
{% include scripts/time.coffee %}
{% include scripts/popover.coffee %}
{% include scripts/form/basic.coffee %}
{% include scripts/form/create.coffee %}
{% include scripts/form/csv.coffee %}