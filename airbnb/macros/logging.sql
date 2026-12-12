{% macro learn_logging() %}
    {{ log("Call your mom!", info=True) }}
    {# log("Call your dad!", info=True) #}
{% endmacro %}