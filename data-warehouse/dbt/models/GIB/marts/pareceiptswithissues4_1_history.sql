-- source: stg_pareceiptswithissues4_1  pk: prm_code
SELECT
  prm_code,
  prm_date,
  prm_amt,
  prm_pol_batch_no,
  prm_receipt_no,
  prm_receipt_date,
  prm_pol_policy_no,
  pol_policy_no,
  pol_batch_no,
  pol_policy_status,
  pol_reinsured,
  prm_error_message,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY prm_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_pareceiptswithissues4_1') }}
ORDER BY prm_code, valid_from
