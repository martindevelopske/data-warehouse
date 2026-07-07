-- source: stg_gin_agency_web_risks  pk: awr_code
SELECT
  awr_code,
  awr_ipu_pol_batch_no,
  awr_ipu_pol_policy_no,
  awr_cur_symbol,
  awr_ipu_property_id,
  awr_ipu_item_desc,
  awr_ipu_wef,
  awr_ipu_wet,
  awr_ipu_value,
  awr_ipu_endos_diff_amt,
  awr_ipu_comm_rate,
  awr_ipu_comm_endos_diff_amt,
  awr_insured_code,
  awr_sub_class,
  awr_cover_type,
  awr_mps_reg_no,
  awr_mps_make,
  awr_mps_cubic_capacity,
  awr_mps_yr_manft,
  awr_mps_carry_capacity,
  awr_mps_body_type,
  awr_mps_chasis_no,
  awr_mps_color,
  awr_mcoms_reg_no,
  awr_mcoms_make,
  awr_mcoms_cubic_capacity,
  awr_mcoms_yr_manft,
  awr_mcoms_carry_capacity,
  awr_mcoms_cover_type,
  awr_mcoms_engine_no,
  awr_mcoms_body_type,
  awr_mps_engine_no,
  awr_ipu_code,
  awr_bind_sht_desc,
  awr_prev_property_id,
  awr_prev_scl_code,
  awr_add_edit,
  awr_cert_no,
  awr_ins_ipu_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY awr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_agency_web_risks') }}
ORDER BY awr_code, valid_from
