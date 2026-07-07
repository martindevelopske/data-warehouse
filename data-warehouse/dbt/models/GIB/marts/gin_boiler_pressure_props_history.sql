-- source: stg_gin_boiler_pressure_props  pk: bpp_item_code
SELECT
  bpp_item_code,
  bpp_makers_name,
  bpp_makers_no,
  bpp_manf_yr,
  bpp_steam_out,
  bpp_pressure,
  bpp_fuel_kind,
  bpp_boiler_type,
  bpp_specs_all_inclusv,
  bpp_prev_acc,
  bpp_main_steam,
  bpp_item_condition,
  bpp_perd_inspect,
  bpp_date_last_inspect,
  bpp_max_load,
  bpp_wrk_prssr,
  bpp_attndts,
  bpp_ipp_code,
  bpp_ipu_code,
  bpp_dtls_insurance,
  bpp_chief_engineer,
  bpp_rail_airport,
  bpp_qr_code,
  bpp_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bpp_item_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_boiler_pressure_props') }}
ORDER BY bpp_item_code, valid_from
