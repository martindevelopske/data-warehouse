-- source: stg_gin_mpesa_statmnt_upload  pk: mps_receipt_no
SELECT
  mps_receipt_no,
  mps_completion_time,
  mps_initiation_time,
  mps_details,
  mps_transaction_status,
  mps_paid_in,
  mps_withdrawn,
  mps_balance,
  mps_balance_confirmed,
  mps_reason_type,
  mps_other_party_info,
  mps_linked_transaction_id,
  mps_acc_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mps_receipt_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_mpesa_statmnt_upload') }}
ORDER BY mps_receipt_no, valid_from
