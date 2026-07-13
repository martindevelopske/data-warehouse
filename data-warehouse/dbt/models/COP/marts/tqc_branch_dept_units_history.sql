-- source: stg_tqc_branch_dept_units  pk: bdu_code
SELECT
  bdu_code,
  bdu_bdep_code,
  bdu_sht_desc,
  bdu_name,
  bdu_supervisor,
  bdu_status,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bdu_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_branch_dept_units') }}
ORDER BY bdu_code, valid_from
