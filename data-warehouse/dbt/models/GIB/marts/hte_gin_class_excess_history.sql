-- source: stg_hte_gin_class_excess  pk: rn_
SELECT
  rn_,
  cex_cla_code,
  cex_code,
  cex_pl_claim_ex_max,
  cex_pl_claim_ex_min,
  cex_pl_claim_ex_rate,
  cex_pl_excess_max,
  cex_pl_excess_min,
  cex_pl_excess_rate,
  cex_tl_claim_ex_max,
  cex_tl_claim_ex_min,
  cex_tl_claim_ex_rate,
  cex_tl_excess_max,
  cex_tl_excess_min,
  cex_tl_excess_rate,
  cex_version,
  cex_wef,
  cex_wet,
  cex_computation_type,
  cex_conditions,
  cex_depend_loss_type,
  cex_desc,
  cex_pl_claim_ex_rate_type,
  cex_pl_excess_rate_type,
  cex_tl_claim_ex_rate_type,
  cex_tl_excess_rate_type,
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
FROM {{ ref('stg_hte_gin_class_excess') }}
ORDER BY rn_, valid_from
