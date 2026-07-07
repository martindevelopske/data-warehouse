-- source: stg_gin_car_sec1_sch  pk: csi_code
SELECT
  csi_code,
  csi_ipu_code,
  csi_items,
  csi_amt,
  csi_deductibles,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY csi_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_car_sec1_sch') }}
ORDER BY csi_code, valid_from
