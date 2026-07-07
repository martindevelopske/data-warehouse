-- source: stg_web_section_country_groups  pk: wscg_gs_code
SELECT
  wscg_gs_code,
  wscg_coug_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY wscg_gs_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_web_section_country_groups') }}
ORDER BY wscg_gs_code, valid_from
