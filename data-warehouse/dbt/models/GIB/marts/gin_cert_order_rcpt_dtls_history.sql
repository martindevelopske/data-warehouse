-- source: stg_gin_cert_order_rcpt_dtls  pk: cord_code
SELECT
  cord_code,
  cord_cor_code,
  cord_ctot_code,
  cord_cert_no_from,
  cord_cert_no_to,
  cord_cert_no,
  cord_remarks,
  cord_price,
  cord_amount,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cord_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_cert_order_rcpt_dtls') }}
ORDER BY cord_code, valid_from
