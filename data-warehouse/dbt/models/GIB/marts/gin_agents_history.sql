-- source: stg_gin_agents  pk: agnt_agent_code
SELECT
  agnt_agent_code,
  agnt_sht_desc,
  agnt_brn_code,
  agnt_act_code,
  agnt_agent_commission,
  agnt_credit_allowed,
  agnt_agent_wht_tax,
  agnt_acc_no,
  agnt_print_dbnote,
  agnt_status,
  agnt_comm_allowed,
  agnt_parent_agnt_code,
  agnt_credit_period,
  agnt_date_created,
  agnt_status_eff_date,
  agnt_created_by,
  agnt_checked,
  agnt_check_date,
  agnt_checked_by,
  agnt_comm_status_dt,
  agnt_comm_stat_eff_dt,
  agnt_comm_reserve_rate,
  agnt_annual_budget,
  agnt_comp_comm_arrears,
  agnt_reg_code,
  agnt_contact_person,
  agnt_contact_title,
  agnt_old_sys_agnt_code,
  agnt_bbr_code,
  agnt_bbr_swift_code,
  agnt_mobile_phone,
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
FROM {{ ref('stg_gin_agents') }}
ORDER BY agnt_agent_code, valid_from
