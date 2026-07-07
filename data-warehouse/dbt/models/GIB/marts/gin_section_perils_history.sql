-- source: stg_gin_section_perils  pk: sp_per_code
SELECT
  sp_per_code,
  sp_per_sht_desc,
  sp_sec_sect_code,
  sp_sect_sht_desc,
  sp_sec_scl_code,
  sp_group_code,
  sp_mandatory,
  sp_peril_limit,
  sp_peril_type,
  sp_si_or_limit,
  sp_covt_code,
  sp_covt_sht_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sp_per_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_section_perils') }}
ORDER BY sp_per_code, valid_from
