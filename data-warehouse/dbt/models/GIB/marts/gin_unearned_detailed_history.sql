-- source: stg_gin_unearned_detailed  pk: up_code
SELECT
  up_code,
  up_utrans_code,
  up_scl_code,
  up_brn_code,
  up_agn_code,
  up_cur_code,
  up_pol_policy_no,
  up_pol_batch_no,
  up_ipu_code,
  up_property_id,
  up_policy_cover_from,
  up_policy_cover_to,
  up_days_moths,
  up_earned_mnths_days,
  up_unearned_mnths_days,
  up_unearned_prem,
  up_gross_prem,
  up_gross_comm,
  up_mand_prem,
  up_mand_comm,
  up_quota_prem,
  up_quota_comm,
  up_fstsup_prem,
  up_fstsup_comm,
  up_secsup_prem,
  up_secsup_comm,
  up_facre_prem,
  up_facre_comm,
  up_facob_prem,
  up_facob_comm,
  up_pool_prem,
  up_pool_comm,
  up_unearned_com,
  up_cur_rate,
  up_gross_si,
  up_retained_prem,
  up_earned_si,
  up_unearned_si,
  up_earned_prem,
  up_earned_comm,
  up_ren_endos_no,
  up_coinsurance,
  up_policy_type,
  up_prp_code,
  up_comp_ret_prem,
  up_nett_prem,
  up_net_com,
  up_net_commission,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY up_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_unearned_detailed') }}
ORDER BY up_code, valid_from
