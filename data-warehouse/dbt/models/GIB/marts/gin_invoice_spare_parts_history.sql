-- source: stg_gin_invoice_spare_parts  pk: visp_code
SELECT
  visp_code,
  visp_spt_code,
  visp_cpdt_code,
  visp_cpv_voucher_no,
  visp_amount,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY visp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_invoice_spare_parts') }}
ORDER BY visp_code, valid_from
