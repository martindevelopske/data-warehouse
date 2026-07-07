-- source: stg_gin_claimants  pk: cld_code
SELECT
  cld_code,
  cld_id_no,
  cld_dob,
  cld_address,
  cld_mail_twn,
  cld_phone,
  cld_legal_officer,
  cld_email,
  cld_cou_code,
  cld_other_names,
  cld_surname,
  cld_type,
  cld_relationship,
  cld_third_party,
  cld_height,
  cld_weight,
  cld_mstatus,
  cld_occupation,
  cld_zip,
  cld_gender,
  cld_dl_issue_dt,
  cld_dt_birth,
  cld_mobile_no,
  cld_bank_acc_no,
  cld_bbr_code,
  cld_mobile_phone,
  cld_pin_no,
  cld_prefer_comm,
  cld_pmod_code,
  cld_passport_no,
  cld_date_of_birth,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cld_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_claimants') }}
ORDER BY cld_code, valid_from
