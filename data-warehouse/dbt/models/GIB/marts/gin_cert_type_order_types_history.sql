-- source: stg_gin_cert_type_order_types  pk: ctot_code
SELECT
  ctot_code,
  ctot_ct_code,
  ctot_cto_code,
  ctot_rownum,
  ctot_cert_no,
  ctot_amount,
  ctot_status,
  ctot_date,
  ctot_date_receipt,
  ctot_cert_no_from,
  ctot_cert_no_to,
  ctot_recieved_by,
  ctot_price,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ctot_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_cert_type_order_types') }}
ORDER BY ctot_code, valid_from
