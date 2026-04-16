-- schema.yml에 추가해 dbt test로 실행하는 generic test
-- 사용 예시:
--   models:
--     - name: fct_orders
--       tests:
--         - refactor_parity
--
-- 전제조건: create_refactor_baseline 으로 {model}_baseline 테이블이 존재해야 함

{% test refactor_parity(model) %}

  {% set baseline_relation = adapter.get_relation(
    database=model.database,
    schema=model.schema,
    identifier=model.identifier ~ '_baseline'
  ) %}

  {% if baseline_relation is none %}
    {%- if execute %}
      {{ log("베이스라인 없음 (" ~ model.identifier ~ "_baseline): 테스트 스킵", info=True) }}
    {%- endif %}
    select 1 where false
  {% else %}
    (select * from {{ model }} except distinct select * from {{ baseline_relation }})
    union all
    (select * from {{ baseline_relation }} except distinct select * from {{ model }})
  {% endif %}

{% endtest %}
