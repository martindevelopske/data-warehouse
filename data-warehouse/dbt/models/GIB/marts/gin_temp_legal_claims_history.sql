-- source: stg_gin_temp_legal_claims  pk: voucher_no
SELECT
  voucher_no,
  claim_no,
  amount,
  cpv_payment_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY voucher_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_temp_legal_claims') }}
ORDER BY voucher_no, valid_from
