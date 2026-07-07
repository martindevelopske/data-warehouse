-- source: stg_gin_web_motor_subclass_options  pk: vehicle_regex_code
SELECT
  vehicle_regex_code,
  regex_scl_code,
  regex,
  placeholder,
  call_ims,
  min_seat,
  max_seat,
  min_sum_insured,
  max_sum_insured,
  mso_sitting_capacity,
  mso_tonnage,
  mso_bus_type,
  mso_cert_type,
  color_required,
  engine_no_required,
  cubic_capacity_required,
  log_book_required,
  mcs_cert_type,
  mso_pvt_scl_code,
  mcs_capture_occupants,
  mcs_capture_seating_capacity,
  mcs_binder_applicable,
  mcs_capture_currency,
  mcs_capture_territorial_limits,
  mcs_vehicle_usage_applicable,
  mcs_max_tonnage,
  tonnage_required,
  mcs_capture_mot_power,
  mcs_capture_mileage,
  mcs_capture_metalic_color,
  mcs_capture_condition,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY vehicle_regex_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_motor_subclass_options') }}
ORDER BY vehicle_regex_code, valid_from
