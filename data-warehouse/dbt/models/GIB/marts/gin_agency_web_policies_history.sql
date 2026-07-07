-- source: stg_gin_agency_web_policies  pk: awp_code
SELECT
  awp_code,
  awp_brk_id,
  awp_agn_name,
  awp_agn_sht_desc,
  awp_binder_policy,
  awp_bind_policy_no,
  awp_clnt_code,
  awp_clnt_name,
  awp_cur_symbol,
  awp_pol_authosrised,
  awp_pol_batch_no,
  awp_pol_check_date,
  awp_pol_coinsurance,
  awp_pol_coinsure_leader,
  awp_pol_coinsure_pct,
  awp_pol_comm_amt,
  awp_pol_cur_rate,
  awp_pol_nett_premium,
  awp_policy_cover_from,
  awp_policy_cover_to,
  awp_policy_status,
  awp_policy_type,
  awp_pol_total_sum_insured,
  awp_pol_uw_year,
  awp_risk_note,
  awp_pol_oth_int_parties,
  awp_created_date,
  awp_pol_processed,
  awp_pol_pro_code,
  awp_pol_brn_code,
  awp_pol_tot_endos_diff_amt,
  awp_pol_policy_no,
  awp_pol_wef_dt,
  awp_pol_wet_dt,
  awp_ins_pol_batch_no,
  awp_prev_trans_lapsed,
  awp_prev_lapsed_policy_no,
  awp_ins_pol_policy_no,
  awp_source,
  awp_pol_endos_no,
  awp_bind_sht_desc,
  awp_post_status,
  awp_transaction_code,
  awp_reject_comment,
  awp_pol_remarks,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY awp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_agency_web_policies') }}
ORDER BY awp_code, valid_from
