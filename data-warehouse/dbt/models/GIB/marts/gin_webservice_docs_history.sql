-- source: stg_gin_webservice_docs  pk: wb_code
SELECT
  wb_code,
  wb_pol_batch_no,
  wb_doc,
  wb_doc_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY wb_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_webservice_docs') }}
ORDER BY wb_code, valid_from
