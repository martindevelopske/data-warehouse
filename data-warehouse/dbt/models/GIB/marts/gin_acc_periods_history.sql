-- source: stg_gin_acc_periods  pk: acpr_code
SELECT
  acpr_code,
  acpr_sht_desc,
  acpr_type,
  acpr_wef,
  acpr_wet,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY acpr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_acc_periods') }}
ORDER BY acpr_code, valid_from
