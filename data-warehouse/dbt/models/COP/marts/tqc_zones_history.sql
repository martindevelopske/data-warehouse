-- source: stg_tqc_zones  pk: zon_code
SELECT
  zon_code,
  zon_org_code,
  zon_sht_desc,
  zon_name,
  zon_wef,
  zon_wet,
  zon_agn_code,
  zon_post_level,
  zon_mngr_allowed,
  zon_overide_comm_earned,
  zon_reg_mngr_seq_no,
  zon_agn_seq_no,
  zon_pol_seq,
  zon_prop_seq,
  zon_pre_contract_agn_seq_no,
  zon_compt_ov_on_own_buss,
  zon_bbr_ref_code,
  zon_loc_code,
  zon_created_by,
  zon_created_date,
  zon_modified_by,
  zon_modified_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY zon_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_zones') }}
ORDER BY zon_code, valid_from
