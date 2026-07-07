-- source: stg_pa_receipts_to  pk: polno_new
SELECT
  polno_new,
  receipt_da,
  receipt_no,
  prem,
  premcode,
  cfcno,
  policyno,
  loaded,
  remarks,
  rownumber,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY polno_new ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_pa_receipts_to') }}
ORDER BY polno_new, valid_from
