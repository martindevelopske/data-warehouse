-- source: stg_gin_loaded_receipts_summary  pk: lrs_code
SELECT
  lrs_code,
  lrs_trans_no,
  lrs_date,
  lrs_cheque_no,
  lrs_amt,
  lrs_receipt_no,
  lrs_receipt_date,
  lrs_allocated_amt,
  lrs_done_by,
  lrs_source,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY lrs_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_loaded_receipts_summary') }}
ORDER BY lrs_code, valid_from
