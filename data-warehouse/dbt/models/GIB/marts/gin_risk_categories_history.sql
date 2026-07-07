-- source: stg_gin_risk_categories  pk: rc_code
SELECT
  rc_code,
  rc_sht_desc,
  rc_desc,
  rc_business_nature,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_risk_categories') }}
ORDER BY rc_code, valid_from
