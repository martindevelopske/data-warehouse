-- source: stg_gin_clm_treaty_reserve_ceded  pk: ctrc_code
SELECT
  ctrc_code,
  ctrc_rei_code,
  ctrc_cmb_claim_no,
  ctrc_trt_amt_pcur,
  ctrc_trt_amt_tcur,
  ctrc_uwyr,
  ctrc_rate,
  ctrc_acpr_code,
  ctrc_acpr_sht_desc,
  ctrc_pol_batch_no,
  ctrc_scl_code,
  ctrc_pol_cur_code,
  ctrc_trt_cur_code,
  ctrc_pol_cur_symbol,
  ctrc_trt_cur_symbol,
  ctrc_trs_code,
  ctrc_clmrev_code,
  ctrc_rei_trs_sht_desc,
  ctrc_ggt_trans_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ctrc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_clm_treaty_reserve_ceded') }}
ORDER BY ctrc_code, valid_from
