-- source: stg_tqc_direct_debit_rec  pk: ddd_amount
SELECT
  ddd_amount,
  ddh_bbr_sht_desc,
  ddh_clnt_bank_acc_no,
  dd_bbr_sht_desc,
  dd_acc_no,
  dd_policies,
  ddh_acc_holder,
  dd_code,
  dd_book_date,
  dd_gen_date_value,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ddd_amount ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_direct_debit_rec') }}
ORDER BY ddd_amount, valid_from
