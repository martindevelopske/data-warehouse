-- source: stg_gin_subcl_sction_excess  pk: ssex_code
SELECT
  ssex_code,
  ssex_desc,
  ssex_scl_code,
  ssex_sect_code,
  ssex_bind_code,
  ssex_bind_type,
  ssex_sect_sht_desc,
  ssex_depend_loss_type,
  ssex_tl_excess_rate_type,
  ssex_tl_excess_rate,
  ssex_tl_excess_min,
  ssex_tl_excess_max,
  ssex_tl_claim_ex_rate_type,
  ssex_tl_claim_ex_rate,
  ssex_tl_claim_ex_min,
  ssex_tl_claim_ex_max,
  ssex_pl_excess_rate_type,
  ssex_pl_excess_rate,
  ssex_pl_excess_min,
  ssex_pl_excess_max,
  ssex_pl_claim_ex_rate_type,
  ssex_pl_claim_ex_rate,
  ssex_pl_claim_ex_min,
  ssex_pl_claim_ex_max,
  ssex_conditions,
  ssex_computation_type,
  ssex_wef,
  ssex_wet,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ssex_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_subcl_sction_excess') }}
ORDER BY ssex_code, valid_from
