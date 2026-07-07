-- source: stg_gin_web_uploaded_documents  pk: udoc_code
SELECT
  udoc_code,
  udoc_ref_no,
  udoc_trans_type,
  udoc_doc_type,
  udoc_rdoc_code,
  udoc_path,
  udoc_active,
  udoc_doc_id,
  udoc_ref_no1,
  udoc_file_size,
  udoc_file_name,
  udoc_risk_id,
  udoc_upload_date,
  udoc_upload_id,
  udoc_clnt_code,
  udoc_qr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY udoc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_uploaded_documents') }}
ORDER BY udoc_code, valid_from
