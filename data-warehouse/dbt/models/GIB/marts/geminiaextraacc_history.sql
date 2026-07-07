-- source: stg_geminiaextraacc  pk: accountcode
SELECT
  accountcode,
  accounttype,
  agency,
  address1,
  address2,
  town,
  joiningdate,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY accountcode ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_geminiaextraacc') }}
ORDER BY accountcode, valid_from
