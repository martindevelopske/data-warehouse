-- source: stg_oauth_approvals  pk: userid
SELECT
  userid,
  clientid,
  scope,
  status,
  expiresat,
  lastmodifiedat,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY userid ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_oauth_approvals') }}
ORDER BY userid, valid_from
