-- source: stg_gin_cert_type_orders  pk: cto_code
SELECT
  cto_code,
  cto_sht_desc,
  cto_prepared_by,
  cto_prepared_date,
  cto_date,
  cto_recipient,
  cto_authorized_date,
  cto_authorized_by,
  cto_status,
  cto_amount,
  cto_chq_no,
  cto_chq_amount,
  cto_chq_date,
  cto_chq_auth_by,
  cto_payee,
  cto_authorized,
  cto_remarks,
  cto_status_updt_by,
  cto_status_updt_date,
  cto_spr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cto_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_cert_type_orders') }}
ORDER BY cto_code, valid_from
