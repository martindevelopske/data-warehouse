-- source: stg_gin_trip_policy_sec1  pk: gtps_code
SELECT
  gtps_code,
  gtps_ipu_code,
  gtps_item,
  gtps_desc,
  gtps_liab_limit,
  gtps_qr_code,
  gtps_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gtps_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_trip_policy_sec1') }}
ORDER BY gtps_code, valid_from
