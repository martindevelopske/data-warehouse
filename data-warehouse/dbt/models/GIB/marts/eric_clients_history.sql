-- source: stg_eric_clients  pk: client_id
SELECT
  client_id,
  client_name,
  gis_agent_id,
  gis_agent_sht,
  gis_agent_name,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY client_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_eric_clients') }}
ORDER BY client_id, valid_from
