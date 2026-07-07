-- source: stg_gin_transaction_details  pk: tran_no
SELECT
  tran_no,
  tran_mtran_code,
  tran_date,
  tran_dc,
  tran_trnt_code,
  tran_amount,
  tran_tran_acc,
  tran_contra_acc,
  tran_usrname,
  tran_pol_batch_no,
  tran_item_type,
  tran_scl_code,
  tran_agn_code,
  tran_act_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tran_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_transaction_details') }}
ORDER BY tran_no, valid_from
