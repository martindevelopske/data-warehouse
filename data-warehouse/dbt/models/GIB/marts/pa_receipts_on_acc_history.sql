-- source: stg_pa_receipts_on_acc  pk: rowno
SELECT
  rowno,
  policyno,
  nameofinsured,
  premiumpaid,
  receiptno,
  loaded,
  batchno,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rowno ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_pa_receipts_on_acc') }}
ORDER BY rowno, valid_from
