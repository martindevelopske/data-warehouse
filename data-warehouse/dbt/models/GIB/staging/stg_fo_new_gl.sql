-- source: GIB.tq_gis.fo_new_gl  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'fng_agnt_sht_desc') AS fng_agnt_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fng_agnt_name') AS fng_agnt_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fng_agnt_acc') AS fng_agnt_acc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'fo_new_gl'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
