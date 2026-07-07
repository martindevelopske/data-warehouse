-- source: stg_gin_dms_docs  pk: doc_code
SELECT
  doc_code,
  doc_status,
  doc_alfresco_id,
  doc_name,
  doc_date_created,
  doc_verified_by,
  doc_verify_date,
  doc_version,
  doc_process_ref,
  doc_process,
  doc_rejected_by,
  doc_rejected_date,
  doc_reject_reason,
  doc_type,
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
FROM {{ ref('stg_gin_dms_docs') }}
ORDER BY doc_code, valid_from
