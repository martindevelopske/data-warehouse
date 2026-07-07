-- source: stg_gin_pol_rein_xol_risk_details  pk: prxrd_code
SELECT
  prxrd_code,
  prxrd_risk_prem_amt,
  prxrd_risk_own_ret_amt,
  prxrd_cur_code,
  prxrd_exch_rate,
  prprd_xas_code,
  prxrd_rein_xol_rate,
  prxrd_ipu_code,
  prxrd_scl_code,
  prxrd_pol_batch_no,
  prxrd_rein_xol_amt,
  prxrd_rein_xol_comm_rate,
  prxrd_rein_xol_vat_rate,
  prxrd_rein_xol_comm_amt,
  prxrd_rein_xol_vat_amt,
  prxrd_prev_prxrd_code,
  prxrd_ggt_tran_no,
  prxrd_property_id,
  prxrd_uwyr,
  prxrd_pol_ren_endos_no,
  prxrd_date,
  prxrd_risk_trt_own_ret_amt,
  prxrd_xols_code,
  prxrd_xol_net_amt,
  prxrd_refund_prem,
  prxrd_refund_comm,
  prxrd_prrd_code,
  prxrd_xol_si,
  prxrd_prev_xol_amt,
  prxrd_prev_xol_comm_rate,
  prxrd_prev_xol_rate,
  prxrd_xol_cleaned,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY prxrd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_pol_rein_xol_risk_details') }}
ORDER BY prxrd_code, valid_from
