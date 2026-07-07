-- source: GIB.tq_gis.gin_court_filed_items  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gcf_code')  AS gcf_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gcf_gcc_code') AS gcf_gcc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcf_item_desc') AS gcf_item_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcf_item_filed') AS gcf_item_filed,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_court_filed_items'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
