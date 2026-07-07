-- source: stg_gin_sect_prl_excess_rates  pk: sper_code
SELECT
  sper_code,
  sper_sspr_code,
  sper_sect_code,
  sper_scl_ode,
  sper_rng_from,
  sper_rng_to,
  sper_pl_type,
  sper_pl_amt,
  sper_pl_max_type,
  sper_pl_max_amt,
  sper_tl_type,
  sper_tl_amt,
  sper_tl_max_type,
  sper_tl_max_amt,
  sper_loss_type,
  sper_excess_type,
  sper_excess,
  sper_excess_min,
  sper_excess_max,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sper_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_sect_prl_excess_rates') }}
ORDER BY sper_code, valid_from
