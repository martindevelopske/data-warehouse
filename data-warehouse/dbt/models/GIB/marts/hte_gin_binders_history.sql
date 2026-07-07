-- source: stg_hte_gin_binders  pk: rn_
SELECT
  rn_,
  bind_act_code,
  bind_cur_code,
  bind_default,
  bind_max_exposure,
  bind_mobile_enabled,
  bind_new_bind_code,
  bind_pol_batch_no,
  bind_pro_code,
  bind_type,
  bind_web_default,
  bind_agnt_agent_code,
  bind_code,
  bind_scl_code,
  bind_wef_date,
  bind_wet_date,
  bin_pro_sht_desc,
  bind_agnt_sht_desc,
  bind_pro_sht_desc,
  bind_comm_type,
  bind_lta_type,
  bind_policy_no,
  bind_sht_desc,
  bind_contract_doc,
  bind_name,
  bind_remarks,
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
FROM {{ ref('stg_hte_gin_binders') }}
ORDER BY rn_, valid_from
