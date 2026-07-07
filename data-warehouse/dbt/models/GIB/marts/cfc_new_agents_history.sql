-- source: stg_cfc_new_agents  pk: old_agtno
SELECT
  old_agtno,
  agtname,
  new_agt_no,
  agt_agency_new,
  oldagtdotted,
  newagtdotted,
  exit_date,
  status_nov11,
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
FROM {{ ref('stg_cfc_new_agents') }}
ORDER BY old_agtno, valid_from
