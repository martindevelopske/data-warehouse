-- source: stg_hte_gin_special_prem_rates  pk: rn_
SELECT
  rn_,
  spr_alb_from,
  spr_alb_to,
  spr_bind_code,
  spr_code,
  spr_division_factor,
  spr_multiplier_rate,
  spr_multplier_div_fact,
  spr_pcp_code,
  spr_prem_endos_minimum_amt,
  spr_prem_minimum_amt,
  spr_rate,
  spr_scl_code,
  spr_sect_code,
  spr_wef,
  spr_wet,
  spr_ncd_level,
  spr_prorated_full,
  spr_rate_desc,
  spr_rate_type,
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
FROM {{ ref('stg_hte_gin_special_prem_rates') }}
ORDER BY rn_, valid_from
