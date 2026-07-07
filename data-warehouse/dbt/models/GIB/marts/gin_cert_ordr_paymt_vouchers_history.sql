-- source: stg_gin_cert_ordr_paymt_vouchers  pk: copv_code
SELECT
  copv_code,
  copv_date,
  copv_cto_code,
  copv_amount,
  copv_prepared_by,
  copv_prepared_date,
  copv_paid,
  copv_amt_paid,
  copv_payee,
  copv_remarks,
  copv_spr_code,
  copv_payable,
  copv_vat_amount,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY copv_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_cert_ordr_paymt_vouchers') }}
ORDER BY copv_code, valid_from
