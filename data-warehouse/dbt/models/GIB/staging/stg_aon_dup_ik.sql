-- source: GIB.tq_gis.aon_dup_ik  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'source')   AS source,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aon_client_id') AS aon_client_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prp_code')  AS prp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prp_sht_desc') AS prp_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prp_surname') AS prp_surname,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'aon_dup_ik'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
