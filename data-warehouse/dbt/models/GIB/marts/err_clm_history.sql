-- source: stg_err_clm  pk: old_claim
SELECT
  old_claim,
  new_claim,
  errm,
  oldclaim_no,
  newclaim_no,
  err,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY old_claim ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_err_clm') }}
ORDER BY old_claim, valid_from
