-- source: stg_new_claim_numbers  pk: old_claim_no
SELECT
  old_claim_no,
  current_claim_no,
  new_claimno,
  renamed,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY old_claim_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_new_claim_numbers') }}
ORDER BY old_claim_no, valid_from
