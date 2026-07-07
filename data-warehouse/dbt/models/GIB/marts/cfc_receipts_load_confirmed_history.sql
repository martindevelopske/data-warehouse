-- source: stg_cfc_receipts_load_confirmed  pk: cfcno
SELECT
  cfcno,
  policyno,
  freq,
  incept_month,
  premcode,
  prem,
  trntype,
  sno,
  recieve_month,
  rc_for_month,
  resolved_type,
  act_status,
  status_date,
  receipt_no,
  receipt_date,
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
FROM {{ ref('stg_cfc_receipts_load_confirmed') }}
ORDER BY cfcno, valid_from
