-- source: stg_gin_clm_treaty_recoveries  pk: ctrtr_code
SELECT
  ctrtr_code,
  ctrtr_rei_code,
  ctrtr_cmb_claim_no,
  ctrtr_trt_amt_pcur,
  ctrtr_trt_amt_tcur,
  ctrtr_uwyr,
  ctrtr_rate,
  ctrtr_acpr_code,
  ctrtr_acpr_sht_desc,
  ctrtr_pol_batch_no,
  ctrtr_scl_code,
  ctrtr_pol_cur_code,
  ctrtr_trt_cur_code,
  ctrtr_pol_cur_symbol,
  ctrtr_trt_cur_symbol,
  ctrtr_trs_code,
  ctrtr__rei_trs_sht_desc,
  ctrtr_ggt_trans_no,
  ctrtr_ggt_trans_date,
  ctrtr_auth_dt,
  ctrtr_cpv_code,
  ctrtr_clmr_code,
  ctrtr_drcr_no,
  ctrtr_cpv_vchr_cur_code,
  ctrtr_cur_symbol,
  ctrtr_cur_rate,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ctrtr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_clm_treaty_recoveries') }}
ORDER BY ctrtr_code, valid_from
