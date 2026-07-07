-- source: stg_mpesa_paymnt_analysis_tbl  pk: mpc_receipt_no
SELECT
  mpc_receipt_no,
  mpc_details,
  mpc_transaction_status,
  mpc_paid_in,
  mpc_withdrawn,
  mpc_reason_type,
  mpc_other_party_info,
  mpc_linked_trans_id,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mpc_receipt_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_mpesa_paymnt_analysis_tbl') }}
ORDER BY mpc_receipt_no, valid_from
