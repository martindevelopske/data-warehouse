-- source: stg_gin_motor_contigent_sch  pk: mcs_code
SELECT
  mcs_code,
  mcs_ipu_code,
  mcs_vehicle_covered,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mcs_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_motor_contigent_sch') }}
ORDER BY mcs_code, valid_from
