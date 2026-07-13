-- source: stg_tqc_org_subdivisions  pk: osd_code
SELECT
  osd_code,
  osd_parent_osd_code,
  osd_dlt_code,
  osd_odl_code,
  osd_name,
  osd_wef,
  osd_div_head_agn_code,
  osd_sys_code,
  osd_brn_code,
  osd_reg_code,
  osd_post_level,
  osd_manager_allwd,
  osd_over_comm_earn,
  osd_id,
  osd_parent_id,
  osd_wet,
  osd_status,
  osd_location_code,
  osd_location,
  osd_urban_area,
  osd_compt_ov_on_own_buss,
  osd_agn_seq_no,
  osd_unit_prefix,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY osd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_org_subdivisions') }}
ORDER BY osd_code, valid_from
