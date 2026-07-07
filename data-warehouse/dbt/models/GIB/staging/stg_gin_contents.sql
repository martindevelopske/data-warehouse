-- source: GIB.tq_gis.gin_contents  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'con_item_no') AS con_item_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'con_desc') AS con_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'con_value') AS con_value,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'con_ipp_code') AS con_ipp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'con_ipu_code') AS con_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'con_code')  AS con_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'con_ren_ipu_code') AS con_ren_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'con_constructed_of') AS con_constructed_of,
  JSONExtractString(if(op = 'd', before_data, after_data), 'con_type') AS con_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'con_qr_code') AS con_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'con_qsr_code') AS con_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_contents'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
