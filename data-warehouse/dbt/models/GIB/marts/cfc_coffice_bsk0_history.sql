-- source: stg_cfc_coffice_bsk0  pk: rcd_sno
SELECT
  rcd_sno,
  policyno,
  pdtno,
  receipt_date,
  receipt_no,
  jvcno,
  prem,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rcd_sno ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_cfc_coffice_bsk0') }}
ORDER BY rcd_sno, valid_from
