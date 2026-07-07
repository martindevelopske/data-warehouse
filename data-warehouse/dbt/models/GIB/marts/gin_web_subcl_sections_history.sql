-- source: stg_gin_web_subcl_sections  pk: sec_wef
SELECT
  sec_wef,
  sec_wet,
  sec_sect_code,
  sec_sect_sht_desc,
  sec_scl_code,
  sec_excess_details,
  sec_sza_code,
  sec_sza_sht_desc,
  sec_sect_type,
  sec_declaration,
  sec_new_sect_code,
  sec_new_sect_sht_desc,
  sec_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sec_wef ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_subcl_sections') }}
ORDER BY sec_wef, valid_from
