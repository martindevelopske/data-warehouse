-- source: stg_gin_agent_commissions  pk: agcom_code
SELECT
  agcom_code,
  agcom_trnt_code,
  agcom_agcom_rate,
  agcom_wef,
  agcom_wet,
  agcom_scl_code,
  agcom_act_code,
  agcom_bind_code,
  agcom_rate_desc,
  agcom_division_factor,
  agcom_rate_type,
  agcom_range_from,
  agcom_range_to,
  agcom_application_lvl,
  agcom_agnt_agent_code,
  agcom_trans_code,
  agcom_max_comm_amt,
  agcom_min_comm_amt,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY agcom_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_agent_commissions') }}
ORDER BY agcom_code, valid_from
