-- source: stg_cfc_prem_after_olas  pk: cfcno
SELECT
  cfcno,
  prem,
  premcode,
  policyno,
  recieve_month,
  rc_for_month,
  source,
  aniv_month,
  gisagent,
  cfcagent,
  confagent,
  curr_status,
  receipt_no,
  receipt_date,
  sno,
  destiny,
  gis_agent,
  prem_code,
  load_status,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cfcno ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_cfc_prem_after_olas') }}
ORDER BY cfcno, valid_from
