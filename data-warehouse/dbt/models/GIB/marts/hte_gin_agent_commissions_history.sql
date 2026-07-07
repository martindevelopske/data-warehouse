-- source: stg_hte_gin_agent_commissions  pk: rn_
SELECT
  rn_,
  agcom_act_code,
  agcom_agnt_agent_code,
  agcom_application_lvl,
  agcom_bind_code,
  agcom_code,
  agcom_comm_type,
  agcom_division_factor,
  agcom_multiplier_rate,
  agcom_organization_code,
  agcom_range_from,
  agcom_range_to,
  agcom_scl_code,
  agcom_term_from,
  agcom_term_to,
  agcom_version,
  agcom_wef,
  agcom_wet,
  agcom_agcom_rate,
  agcom_created_by,
  agcom_lta_type,
  agcom_rate_desc,
  agcom_rate_type,
  agcom_trans_code,
  agcom_trnt_code,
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
FROM {{ ref('stg_hte_gin_agent_commissions') }}
ORDER BY rn_, valid_from
