-- source: stg_gin_rgstd_clmts_dv_perils  pk: rgcdp_code
SELECT
  rgcdp_code,
  rgcdp_rgcd_code,
  rgcdp_clmp_code,
  rgcdp_amount,
  rgcdp_liability_accepted,
  rgcdp_liab_accepted_date,
  rgcdp_liab_conditional,
  rgcdp_cil,
  rgcdp_cil_val_type,
  rgcdp_cil_rate,
  rgcdp_cil_amount,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rgcdp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_rgstd_clmts_dv_perils') }}
ORDER BY rgcdp_code, valid_from
