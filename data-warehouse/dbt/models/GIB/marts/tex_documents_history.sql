-- source: stg_tex_documents  pk: doc_code
SELECT
  doc_code,
  doc_url,
  doc_name,
  doc_type,
  doc_document,
  file_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY doc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tex_documents') }}
ORDER BY doc_code, valid_from
