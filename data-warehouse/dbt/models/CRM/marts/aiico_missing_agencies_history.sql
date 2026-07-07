-- source: stg_aiico_missing_agencies  pk: agent_code
SELECT
  agent_code,
  agent_unit_code,
  agency_code,
  joining_date,
  agent_name,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY agent_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_aiico_missing_agencies') }}
ORDER BY agent_code, valid_from
