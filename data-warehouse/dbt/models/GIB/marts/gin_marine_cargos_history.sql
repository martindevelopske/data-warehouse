-- source: stg_gin_marine_cargos  pk: maca_cover_type
SELECT
  maca_cover_type,
  maca_cert_no,
  maca_packaging,
  maca_weight,
  maca_weight_unit,
  maca_value_basis,
  maca_trans_mode,
  maca_vessel_name,
  maca_despatch_dt,
  maca_origin,
  maca_arrival_est_dt,
  maca_bol_no,
  maca_caf_agent,
  maca_destination,
  maca_transhipment,
  maca_marks_nos,
  maca_consg_name,
  maca_consg_addr,
  maca_container,
  maca_hse_to_hse,
  maca_nof_containers,
  maca_war_cover,
  maca_srcc_cov,
  maca_declare_dt,
  maca_ipp_code,
  maca_ipu_code,
  maca_business,
  maca_cargo_desc,
  maca_max_amt_anysending,
  maca_single_sending,
  maca_conveyance,
  maca_period,
  maca_voyage,
  maca_rates,
  maca_sum_insured,
  maca_excess,
  maca_code,
  maca_qr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY maca_cover_type ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_marine_cargos') }}
ORDER BY maca_cover_type, valid_from
