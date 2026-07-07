-- source: stg_gin_vehicle_make  pk: vmk_code
SELECT
  vmk_code,
  vmk_name,
  vmk_org_code,
  vmk_make_indstr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY vmk_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_vehicle_make') }}
ORDER BY vmk_code, valid_from
