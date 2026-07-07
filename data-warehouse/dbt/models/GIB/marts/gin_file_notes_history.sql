-- source: stg_gin_file_notes  pk: gfn_id
SELECT
  gfn_id,
  gfn_title,
  gfn_content,
  gfn_priority,
  gfn_gcs_code,
  gfn_gcj_code,
  gfn_page_type,
  gfn_created_by,
  gfn_created_date,
  gfn_modified_by,
  gfn_modified_date,
  gfn_status,
  gfn_approved_rejected_date,
  gfn_approved_by,
  gfn_approved_comment,
  gfn_rejected_by,
  gfn_reject_comment,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gfn_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_file_notes') }}
ORDER BY gfn_id, valid_from
