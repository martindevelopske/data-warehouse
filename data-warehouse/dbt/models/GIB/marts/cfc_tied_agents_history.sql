-- source: stg_cfc_tied_agents  pk: cfcagtno
SELECT
  cfcagtno,
  agtname,
  dottedagtno,
  adv_date,
  adv_status,
  status,
  status_date,
  old_cfcagtno,
  cfc_agency,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cfcagtno ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_cfc_tied_agents') }}
ORDER BY cfcagtno, valid_from
