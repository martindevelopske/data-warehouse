-- source: GIB.tq_gis.aon_mapped_client_policy  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'aon_id')   AS aon_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prpcode')   AS prpcode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'shtdesc')  AS shtdesc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policy')   AS policy,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'aon_mapped_client_policy'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
