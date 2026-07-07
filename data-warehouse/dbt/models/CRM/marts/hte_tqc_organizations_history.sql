-- source: stg_hte_tqc_organizations  pk: rn_
SELECT
  rn_,
  org_agn_code,
  org_bbr_code,
  org_bnk_code,
  org_code,
  org_cou_code,
  org_created_date,
  org_cur_code,
  org_grp_code,
  org_modified_date,
  org_sts_code,
  org_twn_code,
  org_addrs,
  org_bank_account_name,
  org_bank_account_no,
  org_created_by,
  org_cus_care_email,
  org_cus_care_name,
  org_cus_care_no1,
  org_cus_care_no2,
  org_ed_code,
  org_email_addrs,
  org_fax,
  org_license,
  org_mobile1,
  org_mobile2,
  org_modified_by,
  org_motto,
  org_name,
  org_paybill,
  org_phy_addrs,
  org_pin_no,
  org_sht_desc,
  org_swift_code,
  org_tel1,
  org_tel2,
  org_type,
  org_vat_number,
  org_web_addrs,
  org_zip,
  org_grp_logo,
  org_logo4,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rn_ ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_hte_tqc_organizations') }}
ORDER BY rn_, valid_from
