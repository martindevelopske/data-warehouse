-- source: stg_claims_perils_cleaning  pk: claim_no
SELECT
  claim_no,
  os_before,
  os_after,
  clm_status,
  cleaned,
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
FROM {{ ref('stg_claims_perils_cleaning') }}
ORDER BY claim_no, valid_from
