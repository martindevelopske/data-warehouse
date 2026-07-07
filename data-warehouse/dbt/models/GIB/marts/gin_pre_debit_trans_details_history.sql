-- source: stg_gin_pre_debit_trans_details  pk: ptran_no
SELECT
  ptran_no,
  ptran_mtran_code,
  ptran_date,
  ptran_dc,
  ptran_trnt_code,
  ptran_amount,
  ptran_tran_acc,
  ptran_contra_acc,
  ptran_usrname,
  ptran_pol_batch_no,
  ptran_item_type,
  ptran_scl_code,
  ptran_pdp_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ptran_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_pre_debit_trans_details') }}
ORDER BY ptran_no, valid_from
