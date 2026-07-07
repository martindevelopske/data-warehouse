-- source: stg_gin_buildings_dp_sch  pk: bds_code
SELECT
  bds_code,
  bds_ipu_code,
  bds_situate,
  bds_constructed_of,
  bds_tot_si,
  bds_itemno,
  bds_qr_code,
  bds_qsr_code,
  bds_section,
  bds_hpds_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bds_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_buildings_dp_sch') }}
ORDER BY bds_code, valid_from
