-- source: stg_gin_xol_treaty_audit_log  pk: xtal_code
SELECT
  xtal_code,
  xtal_xas_code,
  xtal_status,
  xtal_status_by,
  xtal_status_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY xtal_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_xol_treaty_audit_log') }}
ORDER BY xtal_code, valid_from
