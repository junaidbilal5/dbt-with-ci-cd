{%- set apple=["apple1","apple2","apple3"] -%}

{% for i in apple %}
    |{% if i!="apple2" %}
    |  {{ i }}
    {% else %}
    |  i like {{ i  }}
    {% endif %}
{% endfor %}