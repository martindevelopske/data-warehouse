-- source: stg_gin_documents_reqrd  pk: docr_id
SELECT
  docr_id,
  docr_clp_code,
  docr_sht_desc,
  docr_desc,
  docr_level,
  docr_wef,
  docr_wet,
  docr_mandtry,
  docr_cert_doc,
  docr_scl_code,
  docr_lop_doc,
  docr_c_auth_doc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY docr_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_documents_reqrd') }}
ORDER BY docr_id, valid_from
