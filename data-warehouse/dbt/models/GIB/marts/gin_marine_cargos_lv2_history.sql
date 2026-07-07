-- source: stg_gin_marine_cargos_lv2  pk: maca_code
SELECT
  maca_code,
  maca_ipu_code,
  maca_despatch_dt,
  maca_bol_no,
  maca_caf_agent,
  maca_consg_addr,
  maca_container,
  maca_hse_to_hse,
  maca_nof_containers,
  maca_srcc_cov,
  maca_declare_dt,
  maca_single_sending,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY maca_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_marine_cargos_lv2') }}
ORDER BY maca_code, valid_from
