-- source: stg_gin_doc_headers  pk: dhd_code
SELECT
  dhd_code,
  dhd_heading,
  dhd_narration,
  dhd_pro_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY dhd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_doc_headers') }}
ORDER BY dhd_code, valid_from
