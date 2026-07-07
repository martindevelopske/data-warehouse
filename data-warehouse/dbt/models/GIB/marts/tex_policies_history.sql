-- source: stg_tex_policies  pk: pol_id
SELECT
  pol_id,
  pol_tot_endos_diff_amt,
  pol_agnt_agent_code,
  pol_bind_code,
  pol_brn_sht_desc,
  pol_coin_tot_prem,
  pol_coinsurance_share,
  pol_remarks,
  pol_cur_symbol,
  pol_drcr_no,
  pol_endorsement_no,
  pol_currency_rate,
  pol_wet_dt,
  pol_total_fap,
  pol_health_tax,
  pol_inception_dt,
  pol_client_policy_number,
  pol_comm_amt,
  pol_motor_levy,
  pol_duties,
  pol_freq_of_payment,
  pol_phfund,
  pol_current_status,
  pol_policy_no,
  pol_policy_status,
  pol_pro_code,
  pol_road_safety_tax,
  pol_certchg,
  pol_total_sum_insured,
  pol_tot_tl,
  pol_tran_type,
  pol_wef_dt,
  pol_wtht,
  pol_brn_code,
  pol_client_code,
  pol_int_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pol_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tex_policies') }}
ORDER BY pol_id, valid_from
