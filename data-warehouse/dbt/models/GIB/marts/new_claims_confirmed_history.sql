-- source: stg_new_claims_confirmed  pk: pol
SELECT
  pol,
  claim,
  prexix,
  ty,
  yr,
  scl,
  bra,
  sno,
  new_no,
  new,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pol ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_new_claims_confirmed') }}
ORDER BY pol, valid_from
