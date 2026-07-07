-- source: stg_claims_recoveries_cleaning  pk: claim_no
SELECT
  claim_no,
  os_before,
  os_after,
  auth_os,
  unauth_os,
  auth_rsv,
  unauth_rsv,
  auth_pymnts,
  unauth_pymnts,
  auth_rcvry,
  unauth_rcvry,
  new_formula_os,
  old_formula_incurred,
  new_formula_incurred,
  cleaned,
  clm_status,
  remarks,
  clm_dateno,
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
FROM {{ ref('stg_claims_recoveries_cleaning') }}
ORDER BY claim_no, valid_from
