-- source: stg_tqc_branches  pk: brn_code
SELECT
  brn_code,
  brn_sht_desc,
  brn_reg_code,
  brn_name,
  brn_phy_addrs,
  brn_email_addrs,
  brn_post_addrs,
  brn_twn_code,
  brn_cou_code,
  brn_contact,
  brn_manager,
  brn_tel,
  brn_fax,
  brn_gen_pol_clm,
  brn_bns_code,
  brn_agn_code,
  brn_post_level,
  brn_mngr_allowed,
  brn_overide_comm_earned,
  brn_zip_code,
  brn_bra_mngr_seq_no,
  brn_agn_seq_no,
  brn_pol_prefix,
  brn_pol_seq,
  brn_prop_seq,
  brn_web_default,
  brn_pre_contract_agn_seq_no,
  brn_compt_ov_on_own_buss,
  brn_ref,
  brn_ade_code,
  brn_town_name,
  brn_post_code,
  brn_print_addrs,
  brn_statement_email,
  brn_wef,
  brn_wet,
  brn_active_status,
  brn_org_code,
  brn_email_address,
  brn_fetched_from_aims,
  organization_id,
  brn_sts_code,
  brn_modified_date,
  brn_modified_by,
  brn_logo,
  brn_created_date,
  brn_created_by,
  brn_org_id,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY brn_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_branches') }}
ORDER BY brn_code, valid_from
