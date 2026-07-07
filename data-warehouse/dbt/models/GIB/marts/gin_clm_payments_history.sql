-- source: stg_gin_clm_payments  pk: cpmt_code
SELECT
  cpmt_code,
  cpmt_payee_name,
  cpmt_paid_amt,
  cpmt_date_paid,
  cpmt_cheque_no,
  cpmt_cheque_dt,
  cpmt_drawee_bnk,
  cpmt_acpr_code,
  cpmt_acpr_sht_desc,
  cpmt_payment_type,
  cpmt_cmb_claim_no,
  cpmt_claimant_corr_payment,
  cpmt_cpv_voucher_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cpmt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_clm_payments') }}
ORDER BY cpmt_code, valid_from
