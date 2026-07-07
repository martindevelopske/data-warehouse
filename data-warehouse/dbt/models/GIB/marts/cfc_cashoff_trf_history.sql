-- source: stg_cfc_cashoff_trf  pk: policyno
SELECT
  policyno,
  extpol,
  receipt_date,
  receipt_no,
  jvcno,
  prem,
  rcpt_client,
  lineno,
  prm_code,
  prm_source,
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
FROM {{ ref('stg_cfc_cashoff_trf') }}
ORDER BY policyno, valid_from
