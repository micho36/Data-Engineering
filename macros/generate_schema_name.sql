{% macro generate_schema_name(custom_schema_name, node) -%}
    {# If a model has +schema configured, use it exactly (no prefix) #}
    {%- if custom_schema_name is not none -%}
        {{ custom_schema_name | upper }}
    {%- else -%}
        {{ target.schema | upper }}
    {%- endif -%}
{%- endmacro %}
