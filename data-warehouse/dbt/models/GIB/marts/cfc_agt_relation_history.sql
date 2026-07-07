-- source: stg_cfc_agt_relation  pk: agent
SELECT
  agent,
  agent_name,
  agent_rel1_type,
  agent_rel1_agent,
  agent_rel21_type,
  agent_rel2_agent,
  cummcom,
  agtdotted,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY agent ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_cfc_agt_relation') }}
ORDER BY agent, valid_from
