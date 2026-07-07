-- source: GIB.tq_gis.gin_third_party_losses  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpl_code')  AS tpl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpl_tpi_code') AS tpl_tpi_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tpl_desc') AS tpl_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpl_amount') AS tpl_amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tpl_type') AS tpl_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_third_party_losses'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
