-- source: stg_temp_agn_manager_mapping  pk: account_type
SELECT
  account_type,
  status,
  agn_branch,
  correct_branch,
  agn_sht_desc,
  agn_name,
  agn_pin,
  agn_ira_no,
  agn_account_manager,
  correct_account_manager,
  agn_email,
  agn_contacts,
  physical_address,
  agn_bank,
  agn_bank_branch,
  agn_bank_acc_no,
  date_created,
  created_by,
  pk,
  loaded,
  error_msg,
  acc_manager_updated,
  agn_branch_update,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY account_type ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_temp_agn_manager_mapping') }}
ORDER BY account_type, valid_from
