---
permalink: forms
order: 2
form:
  file_url:
    type: text
    description: |
      File URL inside `_data`
      Extensions `json`,`yml`,`yaml`
    pattern: "[\\w\\/]+\\.(json|yml|yaml)"
    required: true
---
# Forms

```liquid
{% raw %}{% include form/form.html id='create-form' %}{% endraw %}
```

{% include form/form.html id='create-form' %}