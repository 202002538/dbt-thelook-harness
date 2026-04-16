{% macro create_refactor_baseline(model_name) %}
  {% if execute %}

    {% set model_nodes = graph.nodes.values()
       | selectattr('resource_type', 'equalto', 'model')
       | selectattr('name', 'equalto', model_name)
       | list %}

    {% if model_nodes | length == 0 %}
      {{ exceptions.raise_compiler_error("모델을 찾을 수 없습니다: " ~ model_name) }}
    {% endif %}

    {% set n = model_nodes[0] %}

    {% set model_rel = adapter.get_relation(
      database=n.database,
      schema=n.schema,
      identifier=n.alias
    ) %}

    {% if model_rel is none %}
      {{ exceptions.raise_compiler_error(
        "Relation이 존재하지 않습니다. 먼저 실행하세요: dbt run --select " ~ model_name
      ) }}
    {% endif %}

    {% set baseline_id = n.alias ~ '_baseline' %}

    {% call statement('create_baseline', fetch_result=False) %}
      create or replace table {{ adapter.quote(n.database) }}.{{ adapter.quote(n.schema) }}.{{ adapter.quote(baseline_id) }}
      as select * from {{ model_rel }}
    {% endcall %}

    {{ log("베이스라인 생성 완료: " ~ n.database ~ "." ~ n.schema ~ "." ~ baseline_id, info=True) }}

  {% endif %}
{% endmacro %}
