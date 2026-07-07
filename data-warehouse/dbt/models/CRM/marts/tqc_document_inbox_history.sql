-- source: stg_tqc_document_inbox  pk: dbox_id
SELECT
  dbox_id,
  dbox_doc_name,
  dbox_doc_url,
  dbox_doc_author,
  dbox_doc_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY dbox_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_document_inbox') }}
ORDER BY dbox_id, valid_from
