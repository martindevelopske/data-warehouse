-- source: stg_tqc_client_employers  pk: code
SELECT
  code,
  clnt_code,
  cou_code,
  town_code,
  pst_zip_code,
  sector_code,
  employer_type,
  employer_name,
  payroll_no,
  min_salary,
  max_salary,
  monthly_income,
  employment_date,
  employer_nos,
  employer_cells,
  employer_fax,
  state_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_client_employers') }}
ORDER BY code, valid_from
