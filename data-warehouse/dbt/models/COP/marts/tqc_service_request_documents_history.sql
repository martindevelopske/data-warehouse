-- source: stg_tqc_service_request_documents  pk: serv_doc_code
SELECT
  serv_doc_code,
  serv_doc_file_name,
  serv_doc_mime_type,
  serv_doc_desc,
  serv_doc_id,
  serv_doc_name,
  serv_posted_by,
  serv_posted_on,
  serv_doc_ref_no,
  serv_doc_remarks,
  serv_doc_tsr_code,
  serv_doc_srd_code,
  serv_doc_srd_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY serv_doc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_service_request_documents') }}
ORDER BY serv_doc_code, valid_from
