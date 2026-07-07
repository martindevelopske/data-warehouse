-- source: GIB.tq_gis.gin_hull_props  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hup_vessel_code') AS hup_vessel_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hup_type_code') AS hup_type_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'hup_serial_number') AS hup_serial_number,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hup_construct_year') AS hup_construct_year,
  JSONExtractString(if(op = 'd', before_data, after_data), 'hup_license_no') AS hup_license_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hup_seating_cap') AS hup_seating_cap,
  JSONExtractString(if(op = 'd', before_data, after_data), 'hup_engine_no') AS hup_engine_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'hup_engine_type') AS hup_engine_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hup_purchase_price') AS hup_purchase_price,
  JSONExtractString(if(op = 'd', before_data, after_data), 'hup_date_of_purchase') AS hup_date_of_purchase,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hup_present_value') AS hup_present_value,
  JSONExtractString(if(op = 'd', before_data, after_data), 'hup_lloyds_ship_no') AS hup_lloyds_ship_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hup_ipp_code') AS hup_ipp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hup_ipu_code') AS hup_ipu_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_hull_props'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
