---
permalink: forms
order: 2
ff:
  nino:
    type: text
    required: 'on'
  sd:
    type: date
    title: Tit
    description: desc
---
# Forms

```liquid
{% raw %}{% include form/create.html %}{% endraw %}
```

{% include form/create.html %}
{% include form.html form=site.data.form.practice csv='practice' %}
{% include form.html form=page.ff %}