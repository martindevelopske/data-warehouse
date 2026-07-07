-- source: stg_gin_quot_sbu_dtls  pk: qd_code
SELECT
  qd_code,
  qd_quot_code,
  qd_unit_code,
  qd_location_code,
  qd_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY qd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_quot_sbu_dtls') }}
ORDER BY qd_code, valid_from
