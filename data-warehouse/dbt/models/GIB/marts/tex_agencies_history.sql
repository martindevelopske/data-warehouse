-- source: stg_tex_agencies  pk: agn_code
SELECT
  agn_code,
  agn_acc_no,
  agn_agent_commission,
  agn_date_created,
  agn_credit_allowed,
  agn_ira_regno,
  agn_name,
  agn_pin,
  agn_sht_desc,
  agn_status,
  agn_status_eff_date,
  agn_agent_wht_tax,
  agn_act_code,
  agn_add_code,
  agn_cou_code,
  agn_ld_code,
  agn_twn_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY agn_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tex_agencies') }}
ORDER BY agn_code, valid_from
