-- source: stg_tex_ren_policies  pk: pol_batch_no
SELECT
  pol_batch_no,
  pol_tot_endos_diff_amt,
  pol_agnt_agent_code,
  pol_bind_code,
  pol_brn_sht_desc,
  pol_coin_tot_prem,
  pol_coinsurance_share,
  pol_remarks,
  pol_cur_symbol,
  pol_cur_rate,
  pol_drcr_no,
  pol_ren_endos_no,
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
  pol_renewal_batch,
  pol_renewal_date,
  pol_road_safety_tax,
  pol_certchg,
  pol_total_sum_insured,
  pol_tot_tl,
  pol_tran_type,
  pol_wef_dt,
  pol_wtht,
  pol_brn_code,
  pol_prp_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pol_batch_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tex_ren_policies') }}
ORDER BY pol_batch_no, valid_from
