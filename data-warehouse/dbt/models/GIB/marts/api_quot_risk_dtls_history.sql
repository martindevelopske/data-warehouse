-- source: stg_api_quot_risk_dtls  pk: qrd_code
SELECT
  qrd_code,
  qrd_qr_code,
  qrd_make_desc,
  qrd_model_desc,
  qrd_bodytype,
  qrd_engine_no,
  qrd_chassisno,
  qrd_log_no,
  qrd_yom,
  qrd_cubic_capacity,
  qrd_fuel_type,
  qrd_colour,
  qrd_seat_capapacity,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY qrd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_api_quot_risk_dtls') }}
ORDER BY qrd_code, valid_from
