-- source: stg_gin_clm_wthtax_pymt_dtls  pk: withtpdt_code
SELECT
  withtpdt_code,
  withtpdt_date,
  withtpdt_amt,
  withtpdt_paid,
  withtpdt_paid_chq_date,
  withtpdt_paid_chq_no,
  withtpdt_paid_vchr_no,
  withtpdt_brn_code,
  withtpdt_prepared_by,
  withtpdt_authorized,
  withtpdt_authorized_by,
  withtpdt_authorize_date,
  withtpdt_payee,
  withtpdt_cur_code,
  withtpdt_chq_amt,
  withtpdt_apco_cor_code,
  withtpdt_voucher_no,
  withtpdt_scl_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY withtpdt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_clm_wthtax_pymt_dtls') }}
ORDER BY withtpdt_code, valid_from
