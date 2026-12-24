---
---
doc = $ document
body = $ 'body'
nwo = '{{ site.github.repository_nwo }}'
github_repo_url = "{{ site.github.api_url }}/repos/#{ nwo }"
doc.on 'submit', 'form.prevent', (e) -> e.preventDefault()

{% include scripts/token.coffee %}
{% include scripts/time.coffee %}
{% include scripts/popover.coffee %}
{% include scripts/ajax.coffee %}
{% include scripts/form/basic.coffee %}
{% include scripts/form/create.coffee %}
{% include scripts/form/csv.coffee %}