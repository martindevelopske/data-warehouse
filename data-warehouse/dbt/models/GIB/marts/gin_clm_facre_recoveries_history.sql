-- source: stg_gin_clm_facre_recoveries  pk: cfrr_code
SELECT
  cfrr_code,
  cfrr_fc_code,
  cfrr_cmb_claim_no,
  cfrc_agnt_agent_code,
  cfrc_agent_sht_desc,
  cfrr_amount,
  cfrr_uwyr,
  cfrr_rate,
  cfrr_acpr_code,
  cfrr_acpr_sht_desc,
  cfrr_pol_batch_no,
  cfrr_scl_code,
  cfrr_pol_cur_code,
  cfrr_pol_cur_symbol,
  cfrr_ggt_trans_no,
  cfrr_ggt_trans_date,
  cfrr_amount_bcur,
  cfrr_cpv_code,
  cfrr_clmr_code,
  cfrr_drcr_no,
  cfrr_facre_type,
  cfrr_trt_cur_code,
  cfrr_cpv_vchr_cur_code,
  cfrr_cur_symbol,
  cfrr_cur_rate,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cfrr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_clm_facre_recoveries') }}
ORDER BY cfrr_code, valid_from
