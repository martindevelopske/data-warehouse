-- source: stg_gin_web_report_types  pk: prpty_code
SELECT
  prpty_code,
  prpty_scl_code,
  prpty_name,
  prpty_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY prpty_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_report_types') }}
ORDER BY prpty_code, valid_from
