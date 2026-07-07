-- source: stg_gin_schedule_details  pk: sd_code
SELECT
  sd_code,
  sd_details,
  sd_organization_code,
  sd_risk_code,
  sd_transaction_type,
  sd_version,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_schedule_details') }}
ORDER BY sd_code, valid_from
