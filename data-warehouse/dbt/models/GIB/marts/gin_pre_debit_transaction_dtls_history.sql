-- source: stg_gin_pre_debit_transaction_dtls  pk: pdtran_no
SELECT
  pdtran_no,
  pdtran_mtran_code,
  pdtran_date,
  pdtran_dc,
  pdtran_trnt_code,
  pdtran_amount,
  pdtran_tran_acc,
  pdtran_contra_acc,
  pdtran_usrname,
  pdtran_pol_batch_no,
  pdtran_item_type,
  pdtran_scl_code,
  pdtran_pdp_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pdtran_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_pre_debit_transaction_dtls') }}
ORDER BY pdtran_no, valid_from
