-- source: stg_claims_b4v4_summary  pk: claim_no
SELECT
  claim_no,
  auth_os,
  unauth_os,
  auth_rsv,
  unauth_rsv,
  auth_pymnts,
  unauth_pymnts,
  auth_rcvry,
  unauth_rcvry,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY claim_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_claims_b4v4_summary') }}
ORDER BY claim_no, valid_from
