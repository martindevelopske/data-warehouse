-- source: stg_gin_binders  pk: bind_code
SELECT
  bind_code,
  bind_agnt_agent_code,
  bind_agnt_sht_desc,
  bind_wef_date,
  bind_wet_date,
  bind_scl_code,
  bind_remarks,
  bind_name,
  bind_act_code,
  bind_pro_code,
  bin_pro_sht_desc,
  bind_pro_sht_desc,
  bind_max_exposure,
  bind_contract_doc,
  bind_new_bind_code,
  bind_sht_desc,
  bind_pol_batch_no,
  bind_type,
  bind_policy_no,
  bind_default,
  bind_web_default,
  bind_cur_code,
  bind_lta_type,
  bind_comm_type,
  bind_mobile_enabled,
  bind_web_name,
  bind_web_enabled,
  bind_version,
  bind_organization_code,
  bind_min_refund_prm,
  bind_min_premium,
  bind_max_refund_prm,
  bind_max_no_beneficiary,
  bind_aa_applicable,
  bind_escalation_percent,
  bind_edit_premium_items,
  bind_broker_code,
  bind_def_aga_code,
  bind_age_limit,
  bind_ct_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bind_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_binders') }}
ORDER BY bind_code, valid_from
