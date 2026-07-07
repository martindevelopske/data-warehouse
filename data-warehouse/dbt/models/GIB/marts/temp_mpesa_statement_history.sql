-- source: stg_temp_mpesa_statement  pk: tms_receipt_no
SELECT
  tms_receipt_no,
  tms_time_stamp,
  tms_amount,
  tms_other_info,
  tms_acc_no,
  tms_sender,
  tms_phone_number,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tms_receipt_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_temp_mpesa_statement') }}
ORDER BY tms_receipt_no, valid_from
