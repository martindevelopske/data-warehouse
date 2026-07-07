-- source: GIB.tq_gis.gin_ins_brk_setups  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ins_code')  AS ins_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ins_brk_id') AS ins_brk_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ins_ref_id') AS ins_ref_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ins_ref_desc') AS ins_ref_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ins_brk_ref_id') AS ins_brk_ref_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ins_brk_ref_desc') AS ins_brk_ref_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ins_ref_type') AS ins_ref_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_ins_brk_setups'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
