-- source: stg_safaricom_transaction_status_callbacks  pk: id
SELECT
  id,
  transaction_id,
  conversation_id,
  originator_conversation_id,
  result_type,
  result_code,
  result_desc,
  debit_party_name,
  debit_account_type,
  credit_party_name,
  credit_party_charges,
  initiated_time,
  finalised_time,
  amount,
  transaction_reason,
  reason_type,
  transaction_status,
  receipt_no,
  occasion,
  raw_body,
  received_at,
  created_at,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_safaricom_transaction_status_callbacks') }}
ORDER BY id, valid_from
