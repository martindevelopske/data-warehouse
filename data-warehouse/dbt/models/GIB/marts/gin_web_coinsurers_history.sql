-- source: stg_gin_web_coinsurers  pk: coin_agnt_agent_code
SELECT
  coin_agnt_agent_code,
  coin_agnt_sht_desc,
  coin_gl_code,
  coin_lead,
  coin_perct,
  coin_prem,
  coin_alp_proposal_no,
  coin_pol_policy_no,
  coin_pol_ren_endos_no,
  coin_pol_batch_no,
  coin_fee_rate,
  coin_fee_amt,
  coin_prem_tax,
  coin_duties,
  coin_si,
  coin_annual_prem,
  coin_coinsurers_polno,
  coin_force_sf_compute,
  coin_fee_type,
  coin_commission,
  coin_whtx,
  pol_batch_no,
  coin_name,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY coin_agnt_agent_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_coinsurers') }}
ORDER BY coin_agnt_agent_code, valid_from
