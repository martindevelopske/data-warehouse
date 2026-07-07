-- source: GIB.tq_gis.gin_marine_claims_bookings  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'mcb_cmb_claim_no') AS mcb_cmb_claim_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mcb_vessel_code') AS mcb_vessel_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mcb_serial_no') AS mcb_serial_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mcb_vessal_damage') AS mcb_vessal_damage,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mcb_nature_of_cargo') AS mcb_nature_of_cargo,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mcb_load_cap') AS mcb_load_cap,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mcb_cargo_weight') AS mcb_cargo_weight,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mcb_weather_cond') AS mcb_weather_cond,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_marine_claims_bookings'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
