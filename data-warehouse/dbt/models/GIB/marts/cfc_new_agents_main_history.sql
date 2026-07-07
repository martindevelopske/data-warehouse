-- source: stg_cfc_new_agents_main  pk: old_agtno
SELECT
  old_agtno,
  agtname,
  new_agt_no,
  agthead,
  new_agency_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY old_agtno ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_cfc_new_agents_main') }}
ORDER BY old_agtno, valid_from
