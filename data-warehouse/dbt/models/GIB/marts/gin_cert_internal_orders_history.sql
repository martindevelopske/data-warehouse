-- source: stg_gin_cert_internal_orders  pk: cio_code
SELECT
  cio_code,
  cio_agn_code,
  cio_brn_code,
  cio_ct_code,
  cio_scl_code,
  cio_prepared_by,
  cio_prepared_date,
  cio_authorized_by,
  cio_authorized_date,
  cio_status,
  cio_cert_from,
  cio_cert_to,
  cio_cert_no,
  cio_source_agn_code,
  cio_cer_code,
  cio_alloc_user,
  cio_alloc_date,
  cio_remarks,
  cio_authorized,
  cio_qty,
  cio_cert_id,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cio_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_cert_internal_orders') }}
ORDER BY cio_code, valid_from
