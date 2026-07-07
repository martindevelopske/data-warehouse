-- source: stg_gin_pol_rein_pool_risk_details  pk: prprd_code
SELECT
  prprd_code,
  prprd_risk_prem_amt,
  prprd_risk_own_ret_amt,
  prprd_risk_cur_code,
  prprd_risk_exch_rate,
  prprd_scrpr_code,
  prprd_rein_pool_rate,
  prprd_ipu_code,
  prprd_scl_code,
  prprd_covt_code,
  prprd_pol_batch_no,
  prprd_rein_pool_amt,
  prprd_rein_pool_comm_rate,
  prprd_rein_pool_vat_rate,
  prprd_rein_pool_comm_amt,
  prprd_rein_pool_vat_amt,
  prprd_prev_prprd_code,
  prprd_ggt_tran_no,
  prprd_property_id,
  prprd_uwyr,
  prprd_pol_ren_endos_no,
  prprd_date,
  prprd_risk_trt_own_ret_amt,
  prprd_pta_code,
  prprd_authorized,
  prprd_authorized_by,
  prprd_auth_date,
  prprd_os_claim_amt,
  prprd_paid_claim_amt,
  prprd_pool_net_amt,
  prprd_refund_prem,
  prprd_refund_comm,
  prprd_prrd_code,
  prprd_pool_si,
  prprd_prev_pool_amt,
  prprd_prev_pool_comm_rate,
  prprd_prev_pool_rate,
  prprd_gross_comp_retention,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY prprd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_pol_rein_pool_risk_details') }}
ORDER BY prprd_code, valid_from
