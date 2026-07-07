-- source: stg_cfc_prem_all_july2012  pk: cfcno
SELECT
  cfcno,
  policyno,
  receipt_date,
  receipt_no,
  prem,
  premcode,
  load_status,
  destiny,
  prem_code,
  policyno_was,
  polno_new,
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
FROM {{ ref('stg_cfc_prem_all_july2012') }}
ORDER BY cfcno, valid_from
