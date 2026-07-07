-- source: stg_gin_web_subcl_covt_sections  pk: scvts_code
SELECT
  scvts_code,
  scvts_scl_code,
  scvts_covt_code,
  scvts_covt_sht_desc,
  scvts_sect_code,
  scvts_sect_sht_desc,
  scvts_sclcovt_code,
  scvts_order,
  scvts_mandatory,
  scvts_calc_group,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY scvts_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_subcl_covt_sections') }}
ORDER BY scvts_code, valid_from
