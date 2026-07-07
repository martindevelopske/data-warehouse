-- source: stg_gin_accounts_dtls_torepost  pk: control_account
SELECT
  control_account,
  account_type,
  debit_balance,
  credit_balance,
  receipt_allocated_amnt,
  receiptno,
  debittrano,
  credittrano,
  crmtranno,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY control_account ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_accounts_dtls_torepost') }}
ORDER BY control_account, valid_from
