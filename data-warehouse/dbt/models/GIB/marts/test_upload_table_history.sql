-- source: stg_test_upload_table  pk: trans_date
SELECT
  trans_date,
  type,
  our_ref,
  other_ref,
  policy_claim_no,
  cover_from,
  cover_to,
  insured_payee,
  transaction_amt,
  stamp_duty,
  training_levy,
  phcf,
  extras,
  whtx,
  comm,
  net_amount,
  settlements,
  balance,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY trans_date ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_test_upload_table') }}
ORDER BY trans_date, valid_from
