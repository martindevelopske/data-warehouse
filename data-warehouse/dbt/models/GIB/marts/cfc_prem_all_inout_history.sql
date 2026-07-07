-- source: stg_cfc_prem_all_inout  pk: cfcno
SELECT
  cfcno,
  policyno,
  sno,
  premcode,
  prem,
  receipt_no,
  receipt_date,
  prem_code,
  load_status,
  destiny,
  origin_tab,
  other_sno,
  other_rcpt,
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
FROM {{ ref('stg_cfc_prem_all_inout') }}
ORDER BY cfcno, valid_from
