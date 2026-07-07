-- source: stg_gin_holiday_journey_sch  pk: hjs_code
SELECT
  hjs_code,
  hjs_ipu_code,
  his_journey,
  hjs_qr_code,
  hjs_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY hjs_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_holiday_journey_sch') }}
ORDER BY hjs_code, valid_from
