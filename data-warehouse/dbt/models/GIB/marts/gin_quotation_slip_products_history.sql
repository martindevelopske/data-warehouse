-- source: stg_gin_quotation_slip_products  pk: qsp_code
SELECT
  qsp_code,
  qsp_pro_code,
  qsp_quos_code,
  qsp_pro_sht_desc,
  qsp_status,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY qsp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_quotation_slip_products') }}
ORDER BY qsp_code, valid_from
