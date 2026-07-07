-- source: stg_gin_clm_business_persons_audit  pk: acbp_code
SELECT
  acbp_code,
  acbp_id_no_old,
  acbp_id_no_new,
  acbp_address_old,
  acbp_address_new,
  acbp_tel_old,
  acbp_tel_new,
  acbp_mobile_no_old,
  acbp_mobile_no_new,
  acbp_email_old,
  acbp_email_new,
  acbp_type_old,
  acbp_type_new,
  acbp_zip_old,
  acbp_zip_new,
  acbp_town_old,
  acbp_town_new,
  acbp_cou_code_new,
  acbp_cou_code_old,
  acbp_name_old,
  acbp_name_new,
  acpb_pin_old,
  acpb_pin_new,
  acbp_bbr_code_old,
  acbp_bbr_code_new,
  acbp_bank_acc_no_old,
  acbp_bank_acc_no_new,
  acbp_bbr_swift_code_old,
  acbp_bbr_swift_code_new,
  acbp_cld_code_old,
  acbp_cld_code_new,
  acbp_changed_date,
  acbp_changed_by,
  acbp_action_done,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY acbp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_clm_business_persons_audit') }}
ORDER BY acbp_code, valid_from
