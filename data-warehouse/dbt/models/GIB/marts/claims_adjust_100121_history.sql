-- source: stg_claims_adjust_100121  pk: ca_claim_no
SELECT
  ca_claim_no,
  ca_policy_no,
  ca_client,
  ca_os_reserve,
  ca_revised_amt,
  ca_movement,
  adjusted,
  ca_confirmed,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ca_claim_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_claims_adjust_100121') }}
ORDER BY ca_claim_no, valid_from
