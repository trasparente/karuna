# Token bootstrap
token = atob localStorage.getItem nwo
if token isnt atob(null)
  body.addClass 'token'
else token = null

doc.on 'submit', '#token-popover form', ->
  token = $('#token-value').val()
  $('#token-popover')[0].hidePopover()
  $('#token-popover form').trigger 'reset'
  auth = get_auth(token).done (user) ->
    get_repo(user, token).done (repo) ->
      # Check PERMISSION.ADMIN
      if repo.permissions.admin
        localStorage.setItem nwo, btoa token
        body.addClass 'token'
        toast 'Token stored', 'success'
      else toast 'Token insufficient'
      return # get_repo
    return # get_auth
  return # token

# Triggered by link onclick attribute
# onclick="token_erase()"
@token_erase = ->
  localStorage.removeItem nwo
  body.removeClass 'token'
  toast 'Token erased'
  return

# AUTH function
# GitHub auth, personal (@token)
get_auth = (token) -> $.get
  url: '{{ site.github.api_url }}/user'
  # headers: { 'Authorization': "token #{ token }" }
  success: (user) -> toast 'Token valid'
  error: (request) ->
    if request.status is 401
      toast 'Token refused 401', 'error'
    else toast "Error #{ request.status }", 'error'
    return # get_auth error

# REPO function
# (@user, @token)
get_repo = (user, token) -> $.get
  url: github_repo_url
  # headers: { 'Authorization': "token #{ token }" }