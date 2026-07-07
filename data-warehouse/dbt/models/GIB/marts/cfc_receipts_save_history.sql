-- source: stg_cfc_receipts_save  pk: cfcno
SELECT
  cfcno,
  policyno,
  freq,
  incept_month,
  premcode,
  prem,
  trntype,
  sno,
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
FROM {{ ref('stg_cfc_receipts_save') }}
ORDER BY cfcno, valid_from
