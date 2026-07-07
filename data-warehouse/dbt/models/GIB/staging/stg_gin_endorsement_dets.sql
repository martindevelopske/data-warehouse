-- source: GIB.tq_gis.gin_endorsement_dets  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'end_code')  AS end_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'end_sht_desc') AS end_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'end_details') AS end_details,
  JSONExtractString(if(op = 'd', before_data, after_data), 'end_rmk_level') AS end_rmk_level,
  JSONExtractString(if(op = 'd', before_data, after_data), 'end_trans_type') AS end_trans_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_endorsement_dets'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
