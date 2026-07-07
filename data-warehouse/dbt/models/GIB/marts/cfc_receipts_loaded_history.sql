-- source: stg_cfc_receipts_loaded  pk: policyno
SELECT
  policyno,
  anv,
  prem,
  receipt_no,
  receipt_date,
  premcode,
  recieve_month,
  rc_for_month,
  status,
  prem_code,
  load_status,
  rownumber,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY policyno ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_cfc_receipts_loaded') }}
ORDER BY policyno, valid_from
