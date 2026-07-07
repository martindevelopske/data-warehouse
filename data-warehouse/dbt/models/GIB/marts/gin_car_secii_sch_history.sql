-- source: stg_gin_car_secii_sch  pk: csii_ipu_code
SELECT
  csii_ipu_code,
  csii_item,
  csii_limits_indemnity,
  csii_deductions,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY csii_ipu_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_car_secii_sch') }}
ORDER BY csii_ipu_code, valid_from
