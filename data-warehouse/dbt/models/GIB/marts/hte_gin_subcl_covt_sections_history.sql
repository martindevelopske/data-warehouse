-- source: stg_hte_gin_subcl_covt_sections  pk: rn_
SELECT
  rn_,
  scvts_mandatory,
  scvts_calc_group,
  scvts_code,
  scvts_covt_code,
  scvts_order,
  scvts_scl_code,
  scvts_sclcovt_code,
  scvts_sect_code,
  scvts_covt_sht_desc,
  scvts_sect_sht_desc,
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
FROM {{ ref('stg_hte_gin_subcl_covt_sections') }}
ORDER BY rn_, valid_from
