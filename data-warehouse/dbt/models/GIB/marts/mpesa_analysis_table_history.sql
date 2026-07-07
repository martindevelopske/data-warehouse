-- source: stg_mpesa_analysis_table  pk: mat_receipt_no
SELECT
  mat_receipt_no,
  mat_completion_time,
  mat_details,
  mat_paid_in,
  mat_withdrawn,
  mat_balance,
  mat_reason_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mat_receipt_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_mpesa_analysis_table') }}
ORDER BY mat_receipt_no, valid_from
