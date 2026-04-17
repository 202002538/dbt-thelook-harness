# CLAUDE.md

## 프로젝트
- dbt 1.11.8 + BigQuery (TheLook eCommerce 공개 데이터셋)
- GCP 프로젝트: `dbt-thelook-practice` / 데이터셋: `thelook_marts` / 소스: `bigquery-public-data.thelook_ecommerce`
- 패키지: `dbt-labs/audit_helper` v0.13.0

## 빌드
- 가상환경: `source venv/Scripts/activate` (repo 루트)
- dbt는 `thelook_analytics/`에서 실행, 프로파일: `~/.dbt/profiles.yml`
- `dbt compile --select <model_name>` — 실행 전 SQL 오류 확인 필수
- `dbt run --select state:modified --state state && cp target/manifest.json state/`
- `dbt run --select <model_name>`
- `dbt clean`

## 테스트
- `dbt test --select <model_name>`
- `dbt source freshness`

## 코드 스타일
- Materialization: staging/intermediate → view, marts → table (`dbt_project.yml` 레이어별 설정)
- schema.yml에 모델 description + 컬럼 테스트 함께 작성

## 금지
- 모든 dbt 명령어는 `--select`로 범위 최소화 — 비용 최적화 최우선
- `*.json`, `.env`, `profiles.yml` 커밋 금지
- dbt run 후 `cp target/manifest.json state/` 생략 금지
- 리팩토링 요청 시 /refactor_test 스킬 실행

## 과거 실수
실수 발생 시 재발하지 않도록 이 섹션에 한 줄로 추가
- GCP 키 gitignore 미설정으로 노출 → `*.json` + 루트 `.gitignore` 정비 완료
- Git Bash에서 `taskkill /PID` → `/PID`가 경로로 해석 오류 → `//PID //F` 사용
- md 파일에 볼드체(`**`) 사용 → 사용하지 않는다
