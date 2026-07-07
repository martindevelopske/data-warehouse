-- source: GIB.tq_gis.gin_web_premium_item_values  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gwpiv_code') AS gwpiv_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gwpiv_bind_code') AS gwpiv_bind_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gwpiv_bind_name') AS gwpiv_bind_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gwpiv_prem_item_name') AS gwpiv_prem_item_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gwpiv_prem_item_value') AS gwpiv_prem_item_value,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_premium_item_values'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
