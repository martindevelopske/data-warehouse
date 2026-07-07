-- source: stg_gin_policy_risk_commissions  pk: prc_code
SELECT
  prc_code,
  prc_ipu_code,
  prc_pol_batch_no,
  prc_agn_code,
  prc_trans_code,
  prc_act_code,
  prc_amount,
  prc_setup_rate,
  prc_used_rate,
  prc_whtax_amount,
  prc_whtax_rate,
  prc_trnt_code,
  prc_disc_type,
  prc_disc_rate,
  prc_disc_amount,
  prc_group,
  prc_premium_amt,
  prc_allowed_amt,
  prc_rounds,
  prc_override_comm,
  prc_range_from,
  prc_range_to,
  prc_division_factor,
  prc_rate_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY prc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_policy_risk_commissions') }}
ORDER BY prc_code, valid_from
