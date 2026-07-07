-- source: stg_fms_trncb_170125  pk: tcb_no
SELECT
  tcb_no,
  tcb_vcb_no,
  tcb_vcb_btc_prd_period,
  tcb_vcb_btc_prd_brh_code,
  tcb_vcb_btc_prd_yer_year,
  tcb_vcb_btc_no,
  tcb_bct_code,
  tcb_type,
  tcb_side,
  tcb_fcamt,
  tcb_bcamt,
  tcb_narrative,
  tcb_currate,
  tcb_chq_no,
  tcb_chq_dt,
  tcb_crt_brh_code,
  tcb_payee,
  tcb_div_code,
  tcb_esc_code,
  tcb_reconciled,
  tcb_recon_type,
  tcb_bst_no,
  tcb_recon_batch,
  tcb_itfc_ref3,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tcb_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_fms_trncb_170125') }}
ORDER BY tcb_no, valid_from
