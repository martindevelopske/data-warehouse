-- source: GIB.tq_gis.aon_unmapped_clients  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prpcode')   AS prpcode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rskid')    AS rskid,
  JSONExtractString(if(op = 'd', before_data, after_data), 'maxwef')   AS maxwef,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'riskcnt')   AS riskcnt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'aon_unmapped_clients'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
