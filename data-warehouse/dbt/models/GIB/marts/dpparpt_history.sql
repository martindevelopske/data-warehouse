-- source: stg_dpparpt  pk: cnt
SELECT
  cnt,
  prm_amt,
  prm_pol_batch_no,
  prm_pol_policy_no,
  prm_receipt_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cnt ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_dpparpt') }}
ORDER BY cnt, valid_from
