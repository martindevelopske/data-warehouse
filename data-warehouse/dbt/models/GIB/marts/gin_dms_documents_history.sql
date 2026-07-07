-- source: stg_gin_dms_documents  pk: dd_code
SELECT
  dd_code,
  dd_doc_id,
  dd_date,
  dd_by,
  dd_processed,
  dd_doc_name,
  dd_process_id,
  dd_trans_type,
  dd_trans_no,
  dd_doc_type,
  dd_remarks,
  dd_group_tckt,
  dd_assigned_by,
  dd_assigned_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY dd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_dms_documents') }}
ORDER BY dd_code, valid_from
