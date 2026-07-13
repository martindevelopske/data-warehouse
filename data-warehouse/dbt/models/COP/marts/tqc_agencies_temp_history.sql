-- source: stg_tqc_agencies_temp  pk: agnl_code
SELECT
  agnl_code,
  agnl_agn_acc_no,
  agnl_account_type,
  agnl_agn_acc_name,
  agnl_agn_physical_address,
  agnl_agn_postal_address,
  agnl_agn_twn_name,
  agnl_agn_reg_code,
  agnl_agn_contact_person,
  agnl_agn_tel1,
  agnl_agn_fax,
  agnl_agn_email_address,
  agnl_agn_date_created,
  agnl_agn_check_date,
  agnl_loaded,
  agnl_agn_branch_name,
  agnl_pin,
  agnl_bank_branch,
  agnl_bank_acc_no,
  agnl_sms_no,
  agnl_channel,
  agnl_sht_desc,
  agnl_agn_act_code,
  agnl_account_manager,
  agnl_accm_acc_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY agnl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_agencies_temp') }}
ORDER BY agnl_code, valid_from
