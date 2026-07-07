-- source: stg_gin_case_reqrd_documents  pk: gcrd_code
SELECT
  gcrd_code,
  gcrd_doc_name,
  gcrd_gcc_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gcrd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_case_reqrd_documents') }}
ORDER BY gcrd_code, valid_from
