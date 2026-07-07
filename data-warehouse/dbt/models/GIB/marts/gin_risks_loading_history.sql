-- source: stg_gin_risks_loading  pk: grl_code
SELECT
  grl_code,
  grl_risk_code,
  grl_risk_id,
  grl_policy_no,
  grl_tq_policy_no,
  grl_sub_class_sht_desc,
  grl_insured_sht_desc,
  grl_covertype_sht_desc,
  grl_cover_from,
  grl_cover_to,
  grl_sum_insured,
  grl_max_exposure,
  grl_gross_prem,
  grl_risk_description,
  grl_make_desc,
  grl_model_desc,
  grl_bodytype,
  grl_engine_no,
  grl_chassisno,
  grl_log_no,
  grl_yom,
  grl_cubic_capacity,
  grl_fuel_type,
  grl_colour,
  grl_seat_capapacity,
  grl_risk_location,
  grl_equake_zone,
  grl_eml_basis,
  grl_eml_value,
  grl_loaded,
  grl_remarks,
  grl_insured_code,
  grl_scl_code,
  grl_bind_code,
  grl_covt_code,
  grl_covt_sht_desc,
  grl_txn_no,
  grl_batch_no,
  grl_loaded_by,
  grl_loaded_dt,
  grl_last_validated_by,
  grl_last_validated_dt,
  grl_ipu_code,
  grl_pol_batch_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY grl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_risks_loading') }}
ORDER BY grl_code, valid_from
