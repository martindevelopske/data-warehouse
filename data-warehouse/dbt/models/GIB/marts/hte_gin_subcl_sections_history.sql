-- source: stg_hte_gin_subcl_sections  pk: rn_
SELECT
  rn_,
  sec_code,
  sec_new_sect_code,
  sec_scl_code,
  sec_sect_code,
  sec_sza_code,
  sec_version,
  sec_wef,
  sec_wet,
  sec_declaration,
  sec_excess_details,
  sec_new_sect_sht_desc,
  sec_sect_sht_desc,
  sec_sect_type,
  sec_sza_sht_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rn_ ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_hte_gin_subcl_sections') }}
ORDER BY rn_, valid_from
