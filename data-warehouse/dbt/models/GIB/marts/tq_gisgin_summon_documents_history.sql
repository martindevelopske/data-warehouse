-- source: stg_tq_gisgin_summon_documents  pk: gsd_code
SELECT
  gsd_code,
  gsd_gcs_code,
  gsd_document_type,
  gsd_file_name,
  gsd_file_path,
  gsd_uploaded_by,
  gsd_uploaded_on,
  gsd_alfresco_doc_id,
  gsd_document_desc,
  gsd_status,
  gsd_created_by,
  gsd_created_on,
  gsd_modified_by,
  gsd_modified_on,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gsd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tq_gisgin_summon_documents') }}
ORDER BY gsd_code, valid_from
