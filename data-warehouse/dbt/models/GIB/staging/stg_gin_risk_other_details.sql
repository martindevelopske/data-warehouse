-- source: GIB.tq_gis.gin_risk_other_details  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rod_code')  AS rod_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rod_item_no') AS rod_item_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rod_item') AS rod_item,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rod_value') AS rod_value,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rod_ipu_code') AS rod_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rod_section') AS rod_section,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rod_qr_code') AS rod_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rod_qsr_code') AS rod_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_risk_other_details'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
