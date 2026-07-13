-- source: stg_hte_tqc_sub_agents  pk: rn_
SELECT
  rn_,
  sa_bbr_code,
  sa_check_date,
  sa_code,
  sa_cou_code,
  sa_date_created,
  sa_id_no,
  sa_inv_exp_date,
  sa_modified_date,
  sa_org_code,
  sa_status_eff_date,
  sa_twn_code,
  sa_usr_code,
  sa__vat_applicable,
  sa_acc_no,
  sa_agent_commission,
  sa_authorised,
  sa_bank_acc_no,
  sa_brn_code,
  sa_country,
  sa_created_by,
  sa_email_address,
  sa_invite_code,
  sa_modified_by,
  sa_name,
  sa_physical_address,
  sa_pin,
  sa_postal_address,
  sa_reg_code,
  sa_sht_desc,
  sa_status,
  sa_tel1,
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
FROM {{ ref('stg_hte_tqc_sub_agents') }}
ORDER BY rn_, valid_from
