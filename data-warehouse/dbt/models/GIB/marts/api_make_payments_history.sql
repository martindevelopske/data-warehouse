-- source: stg_api_make_payments  pk: amp_code
SELECT
  amp_code,
  amp_ipayrefno,
  amp_amount,
  amp_sourceref,
  amp_paid_by,
  amp_request_id,
  amp_date,
  amp_result,
  amp_errmsg,
  amp_receiptno,
  amp_batch_no,
  amp_policyno,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY amp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_api_make_payments') }}
ORDER BY amp_code, valid_from
