-- source: GIB.tq_gis.gin_veh_register  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vehr_code') AS vehr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vehr_vin_chasis') AS vehr_vin_chasis,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vehr_reg_no') AS vehr_reg_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vehr_make') AS vehr_make,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vehr_model') AS vehr_model,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vehr_manuf_year') AS vehr_manuf_year,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_veh_register'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
