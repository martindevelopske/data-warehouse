-- source: stg_gin_agency_web_documents  pk: awd_code
SELECT
  awd_code,
  awd_pol_batch_no,
  awd_doc,
  awd_doc_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY awd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_agency_web_documents') }}
ORDER BY awd_code, valid_from
