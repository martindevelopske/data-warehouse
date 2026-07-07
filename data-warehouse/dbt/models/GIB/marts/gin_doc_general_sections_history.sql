-- source: stg_gin_doc_general_sections  pk: dgs_code
SELECT
  dgs_code,
  dgs_heading,
  dgs_narration,
  dgs_pro_code,
  dgs_dhd_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY dgs_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_doc_general_sections') }}
ORDER BY dgs_code, valid_from
