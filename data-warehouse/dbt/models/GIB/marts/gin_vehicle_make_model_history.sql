-- source: stg_gin_vehicle_make_model  pk: vmm_code
SELECT
  vmm_code,
  vmm_make,
  vmm_model,
  vmm_variant,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY vmm_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_vehicle_make_model') }}
ORDER BY vmm_code, valid_from
