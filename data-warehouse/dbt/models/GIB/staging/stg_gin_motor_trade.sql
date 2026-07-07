-- source: GIB.tq_gis.gin_motor_trade  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtr_ipp_code') AS mtr_ipp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtr_ipu_code') AS mtr_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtr_nof_kg_plates') AS mtr_nof_kg_plates,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtr_max_value') AS mtr_max_value,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtr_min_value') AS mtr_min_value,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtr_nof_vehicle') AS mtr_nof_vehicle,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtr_max_val_freq') AS mtr_max_val_freq,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_motor_trade'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
