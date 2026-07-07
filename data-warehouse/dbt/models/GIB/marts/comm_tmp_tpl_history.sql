-- source: stg_comm_tmp_tpl  pk: transaction_date
SELECT
  transaction_date,
  db_ref,
  cr_ref,
  policy_no,
  gross_commission,
  withholding_tax,
  net_amount,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY transaction_date ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_comm_tmp_tpl') }}
ORDER BY transaction_date, valid_from
