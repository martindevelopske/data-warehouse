-- source: stg_gin_treaty_sliding_commission  pk: tscom_code
SELECT
  tscom_code,
  tscom_range_from,
  tscom_range_to,
  tscom_comm_rate,
  tscom_rei_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tscom_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_treaty_sliding_commission') }}
ORDER BY tscom_code, valid_from
