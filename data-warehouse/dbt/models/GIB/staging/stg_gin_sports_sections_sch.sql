-- source: GIB.tq_gis.gin_sports_sections_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ssc_code')  AS ssc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ssc_ipu_code') AS ssc_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ssc_item') AS ssc_item,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ssc_item_desc') AS ssc_item_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ssc_amt')  AS ssc_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ssc_itemno') AS ssc_itemno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ssc_qr_code') AS ssc_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ssc_qsr_code') AS ssc_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_sports_sections_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
