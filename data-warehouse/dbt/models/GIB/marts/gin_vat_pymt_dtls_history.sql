-- source: stg_gin_vat_pymt_dtls  pk: vapdt_code
SELECT
  vapdt_code,
  vapdt_date,
  vapdt_vat_amt,
  vapdt_paid,
  vapdt_paid_chq_date,
  vapdt_paid_chq_no,
  vapdt_paid_vchr_no,
  vapdt_trans_no,
  vapdt_brn_code,
  vapdt_prepared_by,
  vapdt_authorized,
  vapdt_authorized_by,
  vapdt_authorize_date,
  vapdt_drcr,
  vapdt_payee,
  vapdt_cur_code,
  vapdt_chq_amt,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY vapdt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_vat_pymt_dtls') }}
ORDER BY vapdt_code, valid_from
