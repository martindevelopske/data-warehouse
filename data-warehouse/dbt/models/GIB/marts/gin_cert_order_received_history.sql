-- source: stg_gin_cert_order_received  pk: cor_code
SELECT
  cor_code,
  cor_date,
  cor_rcpt_no,
  cor_rcpt_date,
  cor_cto_code,
  cor_rcpt_by,
  cor_remarks,
  cor_authorized,
  cor_authorized_date,
  cor_authorized_by,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cor_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_cert_order_received') }}
ORDER BY cor_code, valid_from
