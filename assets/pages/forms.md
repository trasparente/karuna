---
permalink: forms
order: 2
---
# Forms

```liquid
{% raw %}{% include form/create.html %}{% endraw %}
```

{% include form/create.html %}
{% include form.html form=site.data.forms.practice csv='tables/practice' %}
{% include form.html form=site.data.forms.serie csv='tables/serie' %}
{% include view.html form=site.data.forms.serie csv='tables/serie' popover=true %}