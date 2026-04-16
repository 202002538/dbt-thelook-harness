# CLAUDE.md

## 프로젝트 개요

TheLook eCommerce 공개 BigQuery 데이터셋을 분석하는 dbt 프로젝트.

- dbt 프로젝트 경로: `thelook_analytics/`
- GCP 프로젝트: `dbt-thelook-practice` / 출력: `thelook_marts` (dev) / 소스: `bigquery-public-data.thelook_ecommerce`

---

## 환경설정

- 셸: Git Bash — Windows 명령어 플래그는 `//` 사용 (예: `taskkill //PID 1234 //F`)
- 가상환경: `source venv/Scripts/activate` (repo 루트)
- dbt는 반드시 `thelook_analytics/`에서 실행 / 프로파일: `~/.dbt/profiles.yml`

```bash
dbt run --select state:modified --state state && cp target/manifest.json state/
dbt run --select <model_name>
dbt compile --select <model_name>
dbt clean
```

---

## Constrain

- 모든 dbt 명령어는 `--select`로 범위 최소화 — 기본 `state:modified`, 비용 최적화 최우선
- `*.json`, `.env`, `profiles.yml` 커밋 금지

---

## Inform

- Materialization: staging/intermediate → `view` (`dbt_project.yml` 레이어별 설정)
- `schema.yml`에 모델 description + 컬럼 테스트 함께 작성

---

## Verify

- 실행 전 `dbt compile --select <model_name>`으로 SQL 오류 확인
- `dbt test --select <model_name>` / `dbt source freshness`

---

## Correct

- dbt run 후 반드시 `cp target/manifest.json state/`까지 한 세트로 실행

---

## 과거 실수

실수 발생 시 재발하지 않도록 이 섹션에 한 줄로 추가

- GCP 키 gitignore 미설정으로 노출 → `*.json` + 루트 `.gitignore` 정비 완료
- Git Bash에서 `taskkill /PID` → `/PID`가 경로로 해석 오류 → `//PID //F` 사용
- md 파일에 볼드체(`**`) 사용 → 사용하지 않는다
