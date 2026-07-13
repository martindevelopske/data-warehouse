-- source: stg_tqc_dms_comments  pk: tdms_code
SELECT
  tdms_code,
  tdms_doc_id,
  tdms_doc_comments,
  tdms_comment_date,
  tdms_done_by,
  tdms_sys_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tdms_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_dms_comments') }}
ORDER BY tdms_code, valid_from
