-- source: stg_gin_judgement_documents  pk: gjd_code
SELECT
  gjd_code,
  gjd_gcj_code,
  gjd_document_type,
  gjd_file_name,
  gjd_file_path,
  gjd_uploaded_by,
  gjd_uploaded_on,
  gjd_alfresco_doc_id,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gjd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_judgement_documents') }}
ORDER BY gjd_code, valid_from
