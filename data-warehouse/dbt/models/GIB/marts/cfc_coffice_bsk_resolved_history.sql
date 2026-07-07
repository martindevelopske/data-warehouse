-- source: stg_cfc_coffice_bsk_resolved  pk: policyno
SELECT
  policyno,
  pdtno,
  receipt_date,
  receipt_no,
  jvcno,
  prem,
  rowno,
  rcd_no,
  load_status,
  destiny,
  prem_code,
  polno_new,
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
FROM {{ ref('stg_cfc_coffice_bsk_resolved') }}
ORDER BY policyno, valid_from
