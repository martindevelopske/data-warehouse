-- source: stg_gin_clm_ri_pool_recoveries  pk: crpr_code
SELECT
  crpr_code,
  crpr_cmb_claim_no,
  crpr_uwyr,
  crpr_rate,
  crpr_amt,
  crpr_pol_batch_no,
  crpr_scl_code,
  crpr_ipu_code,
  crpr_cur_code,
  crpr_cur_sysmbol,
  crpr_ggt_tran_no,
  crpr_ggt_trans_dt,
  crpr_crpc_code,
  crpr_clmp_code,
  crpr_trt_cur_code,
  crpr_amount_bcur,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY crpr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_clm_ri_pool_recoveries') }}
ORDER BY crpr_code, valid_from
