-- source: stg_gin_pedal_cycle  pk: ped_cycle_condition
SELECT
  ped_cycle_condition,
  ped_usage,
  ped_cycle_storage,
  ped_ipp_code,
  ped_ipu_code,
  ped_make,
  ped_frame_no,
  ped_cycle_type,
  ped_manf_yr,
  ped_purchase_yr,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ped_cycle_condition ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_pedal_cycle') }}
ORDER BY ped_cycle_condition, valid_from
