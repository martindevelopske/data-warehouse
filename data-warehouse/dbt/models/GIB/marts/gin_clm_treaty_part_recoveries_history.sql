-- source: stg_gin_clm_treaty_part_recoveries  pk: ctpr_code
SELECT
  ctpr_code,
  ctpr_rei_code,
  ctpr_cmb_claim_no,
  ctpr_trt_amt_pcur,
  ctpr_trt_amt_tcur,
  ctpr_uwyr,
  ctpr_rate,
  ctpr_acpr_code,
  ctpr_acpr_sht_desc,
  ctpr_pol_batch_no,
  ctpr_scl_code,
  ctpr_pol_cur_code,
  ctpr_trt_cur_code,
  ctpr_pol_cur_symbol,
  ctpr_trt_cur_symbol,
  ctpr_trs_code,
  ctpr_ctrtr_code,
  ctpr_agnt_agent_code,
  ctpr_agent_sht_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ctpr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_clm_treaty_part_recoveries') }}
ORDER BY ctpr_code, valid_from
