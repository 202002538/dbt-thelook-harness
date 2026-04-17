# deploy

단순 리팩토링(로직 변경 없이 구조만 수정) 요청 시 반드시 아래 절차를 실행해 수정 전후 데이터 동등성을 검증한다.

## 절차

```bash
# 1. 수정 전 모델 실행 → 베이스라인 스냅샷 생성
dbt run --select <model_name>
dbt run-operation create_refactor_baseline --args '{"model_name": "<model_name>"}'

# 2. 코드 수정

# 3. 수정 후 모델 실행 → 동등성 검사 → 베이스라인 삭제
dbt run --select <model_name>
dbt run-operation check_refactor_parity --args '{"model_name": "<model_name>"}'
dbt run-operation drop_refactor_baseline --args '{"model_name": "<model_name>"}'
```

## 실패 시

코드 수정 후 재검증, 최대 3회.
3회 후에도 실패하면 회차별 수정 내역, diff 행 수, 의심 원인을 정리해 보고.
