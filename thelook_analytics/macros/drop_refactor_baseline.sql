{% macro drop_refactor_baseline(model_name) %}
  {% if execute %}

    {% set model_nodes = graph.nodes.values()
       | selectattr('resource_type', 'equalto', 'model')
       | selectattr('name', 'equalto', model_name)
       | list %}

    {% if model_nodes | length == 0 %}
      {{ exceptions.raise_compiler_error("모델을 찾을 수 없습니다: " ~ model_name) }}
    {% endif %}

    {% set n = model_nodes[0] %}
    {% set baseline_id = n.alias ~ '_baseline' %}

    {% set baseline_rel = adapter.get_relation(
      database=n.database,
      schema=n.schema,
      identifier=baseline_id
    ) %}

    {% if baseline_rel is not none %}
      {% call statement('drop_baseline', fetch_result=False) %}
        drop table if exists {{ baseline_rel }}
      {% endcall %}
      {{ log("베이스라인 삭제 완료: " ~ baseline_id, info=True) }}
    {% else %}
      {{ log("베이스라인 없음 (이미 삭제됨): " ~ baseline_id, info=True) }}
    {% endif %}

  {% endif %}
{% endmacro %}
