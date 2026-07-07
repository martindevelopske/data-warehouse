-- source: stg_gin_court_documents  pk: gcd_code
SELECT
  gcd_code,
  gcd_gcj_code,
  gcd_document_type,
  gcd_document_name,
  gcd_alfresco_id,
  gcd_uploaded_by,
  gcd_uploaded_date,
  gcd_modified_by,
  gcd_modified_date,
  gcd_status,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gcd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_court_documents') }}
ORDER BY gcd_code, valid_from
