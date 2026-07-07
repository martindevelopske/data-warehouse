-- source: stg_gin_web_special_prem_rates  pk: spr_code
SELECT
  spr_code,
  spr_scl_code,
  spr_rate,
  spr_wef,
  spr_wet,
  spr_bind_code,
  spr_alb_from,
  spr_alb_to,
  spr_division_factor,
  spr_rate_type,
  spr_sect_code,
  spr_pcp_code,
  spr_rate_desc,
  spr_prem_minimum_amt,
  spr_prorated_full,
  spr_prem_endos_minimum_amt,
  spr_ncd_level,
  spr_multiplier_rate,
  spr_multplier_div_fact,
  spr_section_type,
  spr_section_min_limit,
  spr_cur_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY spr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_special_prem_rates') }}
ORDER BY spr_code, valid_from
