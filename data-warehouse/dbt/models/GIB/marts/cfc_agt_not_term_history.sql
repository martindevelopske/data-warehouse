-- source: stg_cfc_agt_not_term  pk: agentno
SELECT
  agentno,
  agentname,
  newno,
  status_date,
  adv_by,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY agentno ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_cfc_agt_not_term') }}
ORDER BY agentno, valid_from
