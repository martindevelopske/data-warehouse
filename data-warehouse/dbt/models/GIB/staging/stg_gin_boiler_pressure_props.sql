-- source: GIB.tq_gis.gin_boiler_pressure_props  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bpp_item_code') AS bpp_item_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bpp_makers_name') AS bpp_makers_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bpp_makers_no') AS bpp_makers_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bpp_manf_yr') AS bpp_manf_yr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bpp_steam_out') AS bpp_steam_out,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bpp_pressure') AS bpp_pressure,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bpp_fuel_kind') AS bpp_fuel_kind,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bpp_boiler_type') AS bpp_boiler_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bpp_specs_all_inclusv') AS bpp_specs_all_inclusv,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bpp_prev_acc') AS bpp_prev_acc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bpp_main_steam') AS bpp_main_steam,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bpp_item_condition') AS bpp_item_condition,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bpp_perd_inspect') AS bpp_perd_inspect,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bpp_date_last_inspect') AS bpp_date_last_inspect,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bpp_max_load') AS bpp_max_load,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bpp_wrk_prssr') AS bpp_wrk_prssr,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bpp_attndts') AS bpp_attndts,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bpp_ipp_code') AS bpp_ipp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bpp_ipu_code') AS bpp_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bpp_dtls_insurance') AS bpp_dtls_insurance,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bpp_chief_engineer') AS bpp_chief_engineer,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bpp_rail_airport') AS bpp_rail_airport,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bpp_qr_code') AS bpp_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bpp_qsr_code') AS bpp_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_boiler_pressure_props'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
