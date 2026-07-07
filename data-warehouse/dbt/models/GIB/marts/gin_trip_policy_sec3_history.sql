-- source: stg_gin_trip_policy_sec3  pk: gtpspl_code
SELECT
  gtpspl_code,
  gtpspl_ipu_code,
  gtpspl_limit,
  gtpspl_qr_code,
  gtpspl_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gtpspl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_trip_policy_sec3') }}
ORDER BY gtpspl_code, valid_from
