-- source: stg_tqc_dms_comment  pk: dms_doc_id
SELECT
  dms_doc_id,
  dms_comment,
  dms_user,
  dms_date_created,
  dms_code,
  dms_sys_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY dms_doc_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_dms_comment') }}
ORDER BY dms_doc_id, valid_from
