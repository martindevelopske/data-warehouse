-- source: stg_load_agents  pk: agentname
SELECT
  agentname,
  agttype,
  account,
  code,
  addr1,
  box,
  town,
  a_twn_code,
  a_act_code,
  a_agnt_code,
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
FROM {{ ref('stg_load_agents') }}
ORDER BY agentname, valid_from
