-- source: stg_tqc_fa_agents  pk: fa_agn_code
SELECT
  fa_agn_code,
  fa_agn_org_code,
  fa_agn_sht_desc,
  fa_team_code,
  fa_agn_name,
  fa_agent_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY fa_agn_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_fa_agents') }}
ORDER BY fa_agn_code, valid_from
