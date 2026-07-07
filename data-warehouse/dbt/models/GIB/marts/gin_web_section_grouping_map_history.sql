-- source: stg_gin_web_section_grouping_map  pk: wsgm_code
SELECT
  wsgm_code,
  wsgm_sect_code,
  wsgm_scl_code,
  wsgm_wsg_code,
  wsgm_order,
  wsgm_fetched_from_aims,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY wsgm_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_section_grouping_map') }}
ORDER BY wsgm_code, valid_from
