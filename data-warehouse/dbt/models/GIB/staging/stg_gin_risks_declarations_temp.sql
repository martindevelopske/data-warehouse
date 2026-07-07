-- source: GIB.tq_gis.gin_risks_declarations_temp  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rskdc_code') AS rskdc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rskdc_poldc_code') AS rskdc_poldc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rskdc_ipu_id') AS rskdc_ipu_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rskdc_ipu_property_id') AS rskdc_ipu_property_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rskdc_decl_amount') AS rskdc_decl_amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rskdc_decl_date') AS rskdc_decl_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rskdc_decl_no') AS rskdc_decl_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_risks_declarations_temp'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
