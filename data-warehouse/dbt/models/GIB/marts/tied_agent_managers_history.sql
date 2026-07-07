-- source: stg_tied_agent_managers  pk: tied_to
SELECT
  tied_to,
  manageagency,
  unitmanager,
  agencyno,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tied_to ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tied_agent_managers') }}
ORDER BY tied_to, valid_from
