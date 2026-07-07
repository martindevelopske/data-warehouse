-- source: stg_ri_balance  pk: agentname
SELECT
  agentname,
  kshamount,
  usdamount,
  agentcode,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY agentname ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_ri_balance') }}
ORDER BY agentname, valid_from
