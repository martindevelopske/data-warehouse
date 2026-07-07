-- source: stg_gin_cycle_drivers_sch  pk: cds_code
SELECT
  cds_code,
  cds_ipu_code,
  cds_driver_names,
  cds_itemno,
  cds_qr_code,
  cds_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cds_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_cycle_drivers_sch') }}
ORDER BY cds_code, valid_from
