-- source: GIB.tq_gis.load_product_mapping  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'old_procode') AS old_procode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gis_procode') AS gis_procode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'poltype')  AS poltype,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'load_product_mapping'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
