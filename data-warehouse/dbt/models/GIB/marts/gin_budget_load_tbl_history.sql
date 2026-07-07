-- source: stg_gin_budget_load_tbl  pk: bltl_class_code
SELECT
  bltl_class_code,
  bltl_code,
  bltl_year,
  bltl_month,
  bltl_month_char,
  bltl_amount,
  bltl_trnt_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bltl_class_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_budget_load_tbl') }}
ORDER BY bltl_class_code, valid_from
