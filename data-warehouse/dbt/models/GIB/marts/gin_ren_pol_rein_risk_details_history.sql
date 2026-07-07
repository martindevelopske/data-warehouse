-- source: stg_gin_ren_pol_rein_risk_details  pk: ptotr_code
SELECT
  ptotr_code,
  ptotr_risk_cur_code,
  ptotr_trt_cur_code,
  ptotr_exch_rate,
  ptotr_risk_si_pcur,
  ptotr_risk_si_tcur,
  ptotr_risk_prem_pcur,
  ptotr_risk_prem_tcur,
  ptotr_trt_si_pcur,
  ptotr_trt_si_tcur,
  ptotr_trt_prem_pcur,
  ptotr_trt_prem_tcur,
  ptotr_trt_share,
  ptotr_rei_code,
  ptotr_trt_code,
  ptotr_trt_sht_desc,
  ptotr_clt_scl_code,
  ptotr_rate,
  ptotr_trt_comm_pcur,
  ptotr_trt_comm_tcur,
  ptotr_cession_pct,
  ptotr_property_id,
  ptotr_uwyr,
  ptotr_ipu_code,
  ptotr_pol_batch_no,
  ptotr_pol_policy_no,
  ptotr_pol_ren_endos_no,
  ptotr_acpr_sht_desc,
  ptotr_acpr_code,
  ptotr_risk_cur_symbol,
  ptotr_trt_cur_symbol,
  ptotr_prem_tax_pcur,
  ptotr_prem_tax_tcur,
  ptotr_comm_tax_pcur,
  ptotr_comm_tax_tcur,
  ptotr_ta_code,
  ptotr_as_code,
  ptotr_trs_code,
  ptotr_trs_sht_desc,
  ptotr_rate_type,
  ptotr_remarks,
  ptotr_ggt_tran_no,
  ptotr_tran_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ptotr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_ren_pol_rein_risk_details') }}
ORDER BY ptotr_code, valid_from
