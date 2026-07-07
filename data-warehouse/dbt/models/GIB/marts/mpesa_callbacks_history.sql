-- source: stg_mpesa_callbacks  pk: id
SELECT
  id,
  checkout_request_id,
  result_code,
  result_desc,
  callback_metadata,
  raw_body,
  created_at,
  mpesa_amount,
  mpesa_ref_no,
  mpesa_phone_number,
  transaction_ref_no,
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
FROM {{ ref('stg_mpesa_callbacks') }}
ORDER BY id, valid_from
