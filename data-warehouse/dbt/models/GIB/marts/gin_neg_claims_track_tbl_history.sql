-- source: stg_gin_neg_claims_track_tbl  pk: claimno
SELECT
  claimno,
  claim_errors,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY claimno ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_neg_claims_track_tbl') }}
ORDER BY claimno, valid_from
