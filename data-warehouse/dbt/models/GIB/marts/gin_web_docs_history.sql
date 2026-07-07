-- source: stg_gin_web_docs  pk: qwd_code
SELECT
  qwd_code,
  qwd_sys_module,
  qwd_doc_name,
  qwd_doc_desc,
  qwd_date_added,
  qwd_rdoc_id,
  qwd_quot_code,
  qwd_web_claim_no,
  qwd_doc_url,
  qwd_added_by,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY qwd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_docs') }}
ORDER BY qwd_code, valid_from
