-- source: stg_gin_subcl_sction_perils_map2908  pk: ssprm_code
SELECT
  ssprm_code,
  ssprm_scl_code,
  ssprm_sect_code,
  ssprm_sect_sht_desc,
  ssprm_per_code,
  ssprm_per_sht_desc,
  ssprm_sec_code,
  ssprm_bind_type,
  ssprm_bind_code,
  ssprm_sspr_code,
  ssprm_per_type,
  ssprm_ssprm_code,
  ssprm_ssp_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ssprm_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_subcl_sction_perils_map2908') }}
ORDER BY ssprm_code, valid_from
