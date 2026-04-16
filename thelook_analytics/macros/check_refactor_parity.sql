{% macro check_refactor_parity(model_name) %}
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

    {% set baseline_rel = adapter.get_relation(
      database=n.database,
      schema=n.schema,
      identifier=n.alias ~ '_baseline'
    ) %}

    {% if model_rel is none %}
      {{ exceptions.raise_compiler_error(
        "Relation이 없습니다. 먼저 실행하세요: dbt run --select " ~ model_name
      ) }}
    {% endif %}

    {% if baseline_rel is none %}
      {{ exceptions.raise_compiler_error(
        "베이스라인이 없습니다. 먼저 실행하세요: dbt run-operation create_refactor_baseline --args '{\"model_name\": \"" ~ model_name ~ "\"}'"
      ) }}
    {% endif %}

    {% set diff_sql %}
      select count(*) as diff_count
      from (
        (select * from {{ model_rel }} except distinct select * from {{ baseline_rel }})
        union all
        (select * from {{ baseline_rel }} except distinct select * from {{ model_rel }})
      )
    {% endset %}

    {% set results = run_query(diff_sql) %}
    {% set diff_count = results.columns[0].values()[0] %}

    {% if diff_count == 0 %}
      {{ log("PASS: " ~ model_name ~ " — diff 0행, 리팩토링 동등성 확인 완료.", info=True) }}
    {% else %}
      {{ exceptions.raise_compiler_error(
        "FAIL: " ~ model_name ~ " — " ~ diff_count ~ "행 차이 발생. 코드를 재검토하세요."
      ) }}
    {% endif %}

  {% endif %}
{% endmacro %}
