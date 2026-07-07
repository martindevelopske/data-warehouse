-- source: stg_branhc_bak  pk: brn_code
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
FROM {{ ref('stg_branhc_bak') }}
ORDER BY brn_code, valid_from
