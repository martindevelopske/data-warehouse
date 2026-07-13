-- source: stg_tqc_missed_agents  pk: newid
SELECT
  newid,
  oldcode,
  agent,
  lisence,
  lisencedate,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY newid ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_missed_agents') }}
ORDER BY newid, valid_from
