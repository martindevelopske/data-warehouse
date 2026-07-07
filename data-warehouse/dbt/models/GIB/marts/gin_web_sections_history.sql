-- source: stg_gin_web_sections  pk: sect_code
SELECT
  sect_code,
  sect_sht_desc,
  sect_desc,
  sect_cla_code,
  sect_type,
  sect_excess_details,
  sect_web_desc,
  sect_dtl_desc,
  sect_report_name,
  sect_schengen,
  sect_student,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sect_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_sections') }}
ORDER BY sect_code, valid_from
