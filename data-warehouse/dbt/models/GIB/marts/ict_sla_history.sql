-- source: stg_ict_sla  pk: service
SELECT
  service,
  type,
  start_wef,
  wefyear,
  months,
  currency,
  value,
  now_wet,
  end_date,
  vendor,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY service ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_ict_sla') }}
ORDER BY service, valid_from
