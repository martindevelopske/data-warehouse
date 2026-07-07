-- source: stg_gin_motor_trade  pk: mtr_ipp_code
SELECT
  mtr_ipp_code,
  mtr_ipu_code,
  mtr_nof_kg_plates,
  mtr_max_value,
  mtr_min_value,
  mtr_nof_vehicle,
  mtr_max_val_freq,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mtr_ipp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_motor_trade') }}
ORDER BY mtr_ipp_code, valid_from
