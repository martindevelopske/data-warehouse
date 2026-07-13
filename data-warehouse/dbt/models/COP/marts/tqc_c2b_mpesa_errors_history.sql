-- source: stg_tqc_c2b_mpesa_errors  pk: c2be_code
SELECT
  c2be_code,
  c2be_trans_id,
  c2be_invoice_no,
  c2be_errmsg,
  c2be_msisdn,
  c2be_date,
  c2be_billref_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY c2be_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_c2b_mpesa_errors') }}
ORDER BY c2be_code, valid_from
