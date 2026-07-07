-- source: stg_hte_gin_pol_rein_xol_risk_details  pk: rn_
SELECT
  rn_,
  prxrd_date,
  prxrd_exch_rate,
  prxrd_prev_xol_amt,
  prxrd_prev_xol_comm_rate,
  prxrd_prev_xol_rate,
  prxrd_refund_comm,
  prxrd_refund_prem,
  prxrd_rein_xol_amt,
  prxrd_rein_xol_comm_amt,
  prxrd_rein_xol_comm_rate,
  prxrd_rein_xol_rate,
  prxrd_rein_xol_vat_amt,
  prxrd_rein_xol_vat_rate,
  prxrd_risk_own_ret_amt,
  prxrd_risk_prem_amt,
  prxrd_risk_trt_own_ret_amt,
  prxrd_uwyr,
  prxrd_xol_si,
  prprd_xas_code,
  prxrd_code,
  prxrd_cur_code,
  prxrd_ggt_tran_no,
  prxrd_ipu_code,
  prxrd_pol_batch_no,
  prxrd_prev_prxrd_code,
  prxrd_prrd_code,
  prxrd_scl_code,
  prxrd_xols_code,
  prxrd_pol_ren_endos_no,
  prxrd_property_id,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rn_ ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_hte_gin_pol_rein_xol_risk_details') }}
ORDER BY rn_, valid_from
