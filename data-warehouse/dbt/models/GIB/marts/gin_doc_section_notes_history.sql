-- source: stg_gin_doc_section_notes  pk: dsecn_code
SELECT
  dsecn_code,
  dsecn_note,
  dsecn_dssec_code,
  dsecn_scl_code,
  dsecn_level,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY dsecn_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_doc_section_notes') }}
ORDER BY dsecn_code, valid_from
