-- source: stg_gin_web_subclass_reports  pk: scl_rpt_code
SELECT
  scl_rpt_code,
  scl_code,
  rpt_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY scl_rpt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_subclass_reports') }}
ORDER BY scl_rpt_code, valid_from
