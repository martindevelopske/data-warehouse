-- source: stg_api_web_documents_rec  pk: powd_code
SELECT
  powd_code,
  powd_name,
  powd_document,
  powd_file_type,
  powd_document_type,
  powd_batch_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY powd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_api_web_documents_rec') }}
ORDER BY powd_code, valid_from
