-- source: stg_mpesa_analysis_tbl  pk: receipt_no
SELECT
  receipt_no,
  completion_time,
  initiation_time,
  details,
  paid_in,
  withdrawn,
  reason_type,
  linked_transaction_id,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY receipt_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_mpesa_analysis_tbl') }}
ORDER BY receipt_no, valid_from
