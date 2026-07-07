-- source: stg_gin_unearned_bf_detailed  pk: upbf_code
SELECT
  upbf_code,
  upbf_scl_sht_desc,
  upbf_scl_code,
  upbf_scl_desc,
  upbf_brn_name,
  upbf_brn_code,
  upbf_pol_policy_no,
  upbf_pol_batch_no,
  upbf_pol_ren_endos_no,
  upbf_pol_cover_from,
  upbf_pol_cover_to,
  upbf_cover_period,
  upbf_unearned_period,
  upbf_earned_period,
  upbf_pol_coinsurance,
  upbf_pol_policy_type,
  upbf_cur_code,
  upbf_cur_rate,
  upbf_agn_code,
  upbf_clnt_code,
  upbf_ipu_code,
  upbf_risk_property_id,
  upbf_gross_sum_insured,
  upbf_gross_premium,
  upbf_gross_commission,
  upbf_coin_unearned_prem,
  upbf_unearned_prem,
  upbf_facrein_premium,
  upbf_mand_prem,
  upbf_mand_com,
  upbf_quota_prem,
  upbf_quota_com,
  upbf_fstsup_prem,
  upbf_fstsup_com,
  upbf_secsup_prem,
  upbf_secsup_com,
  upbf_facre_prem,
  upbf_facre_com,
  upbf_pool_prem,
  upbf_pool_com,
  upbf_facre_ob_prem,
  upbf_facre_ob_com,
  upbf_comp_net_prem,
  upbf_unearned_com,
  upbf_unearned_net_com,
  upbf_net_comm,
  upbf_earned_si,
  upbf_unearned_si,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY upbf_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_unearned_bf_detailed') }}
ORDER BY upbf_code, valid_from
