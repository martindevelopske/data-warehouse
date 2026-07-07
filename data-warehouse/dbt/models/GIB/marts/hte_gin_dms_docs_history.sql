-- source: stg_hte_gin_dms_docs  pk: rn_
SELECT
  rn_,
  doc_code,
  doc_date_created,
  doc_rejected_date,
  doc_verify_date,
  doc_alfresco_id,
  doc_name,
  doc_process,
  doc_process_ref,
  doc_reject_reason,
  doc_rejected_by,
  doc_status,
  doc_type,
  doc_verified_by,
  doc_version,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rn_ ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_hte_gin_dms_docs') }}
ORDER BY rn_, valid_from
