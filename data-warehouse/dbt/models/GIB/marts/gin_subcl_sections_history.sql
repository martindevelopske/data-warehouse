-- source: stg_gin_subcl_sections  pk: sec_sect_code
SELECT
  sec_sect_code,
  sec_wef,
  sec_wet,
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
  sec_version,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sec_sect_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_subcl_sections') }}
ORDER BY sec_sect_code, valid_from
