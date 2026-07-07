-- source: stg_cfc_agencies  pk: agencyno
SELECT
  agencyno,
  agencyname,
  agencyhead,
  agentno,
  agent_nos,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY agencyno ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_cfc_agencies') }}
ORDER BY agencyno, valid_from
