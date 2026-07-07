-- source: stg_cfc_agents_master_file  pk: agent_no
SELECT
  agent_no,
  agent_name,
  agent_new_no,
  agent_status,
  agent_status_date,
  agent_pin_no,
  agent_gis_agnt_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY agent_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_cfc_agents_master_file') }}
ORDER BY agent_no, valid_from
