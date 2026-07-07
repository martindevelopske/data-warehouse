-- source: stg_gin_pre_debit_policy_summary  pk: pdps_code
SELECT
  pdps_code,
  pdps_pol_policy_no,
  pdps_uw_year,
  pdps_sum_insured,
  pdps_commission,
  pdps_premium,
  pdps_cur_code,
  pdps_brn_code,
  pdps_cur_symbol,
  pdps_brn_sht_desc,
  pdps_prp_code,
  pdps_current_status,
  pdps_inception_uwyr,
  pdps_pro_code,
  pdps_pro_sht_desc,
  pdps_uwyr_length,
  pdps_coinsure_pct,
  pdps_policy_cover_to,
  pdps_policy_cover_from,
  pdps_policy_status,
  pdps_stamp_duty,
  pdps_tl,
  pdps_other_duties,
  pdps_wtht,
  pdps_prem_tax,
  pdps_tot_reserve,
  pdps_tot_claim_paid,
  pdps_tot_fee_paid,
  pdps_tot_recovery,
  pdps_tot_salvage,
  pdps_agnt_agent_code,
  pdps_agnt_sht_desc,
  pdps_opening_reserve,
  pdps_sum_insured_bcur,
  pdps_commission_bcur,
  pdps_premium_bcur,
  pdps_stamp_duty_bcur,
  pdps_tl_bcur,
  pdps_other_duties_bcur,
  pdps_wtht_bcur,
  pdps_prem_tax_bcur,
  pdps_tot_reserve_bcur,
  pdps_tot_claim_paid_bcur,
  pdps_tot_fee_paid_bcur,
  pdps_tot_recovery_bcur,
  pdps_tot_salvage_bcur,
  pdps_opening_reserve_bcur,
  pdps_pdp_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pdps_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_pre_debit_policy_summary') }}
ORDER BY pdps_code, valid_from
