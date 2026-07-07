-- source: stg_geminiadirectaccount  pk: tqagentcode
SELECT
  tqagentcode,
  agencyname,
  tqclientcode,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tqagentcode ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_geminiadirectaccount') }}
ORDER BY tqagentcode, valid_from
