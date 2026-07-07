-- source: stg_gin_building_sch_dtls  pk: bds_code
SELECT
  bds_code,
  bds_qqtn_code,
  bds_property_loc,
  bds_walling_mtl,
  bds_roofing_mtl,
  bds_vof_hse_contents,
  bds_all_rsk_in_cntry,
  bds_all_rsk_out_cntry,
  bds_tot_si,
  bds_itemno,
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
FROM {{ ref('stg_gin_building_sch_dtls') }}
ORDER BY bds_code, valid_from
