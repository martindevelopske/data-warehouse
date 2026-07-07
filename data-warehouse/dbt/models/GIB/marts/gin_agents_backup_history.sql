-- source: stg_gin_agents_backup  pk: agnt_agent_code
SELECT
  agnt_agent_code,
  agnt_sht_desc,
  agnt_agent_name,
  agnt_post_addrs,
  agnt_town,
  agnt_country,
  agnt_phone_no,
  agnt_fax_no,
  agnt_agent_type,
  agnt_acc_no,
  agnt_brn_code,
  agnt_contact_person,
  agnt_contact_title,
  agnt_physical_address,
  agnt_email_addrs,
  agnt_reinsurer,
  agnt_act_code,
  agnt_pin,
  agnt_cou_code,
  agnt_zip,
  agnt_agent_commission,
  agnt_credit_allowed,
  agnt_agent_wht_tax,
  agnt_print_dbnote,
  agnt_status,
  agnt_credit_period,
  agnt_comm_allowed,
  agnt_group,
  agnt_created_by,
  agnt_created_date,
  agnt_modified_by,
  agnt_modified_date,
  agnt_bbr_code,
  agnt_bbr_swift_code,
  agnt_bank_acc_no,
  agnt_mobile_phone,
  agnt_forgn,
  town,
  region,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY agnt_agent_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_agents_backup') }}
ORDER BY agnt_agent_code, valid_from
