-- source: stg_gin_hull_props  pk: hup_vessel_code
SELECT
  hup_vessel_code,
  hup_type_code,
  hup_serial_number,
  hup_construct_year,
  hup_license_no,
  hup_seating_cap,
  hup_engine_no,
  hup_engine_type,
  hup_purchase_price,
  hup_date_of_purchase,
  hup_present_value,
  hup_lloyds_ship_no,
  hup_ipp_code,
  hup_ipu_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY hup_vessel_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_hull_props') }}
ORDER BY hup_vessel_code, valid_from
