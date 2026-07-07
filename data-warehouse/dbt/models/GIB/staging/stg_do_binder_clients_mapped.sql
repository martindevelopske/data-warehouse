-- source: GIB.tq_gis.do_binder_clients_mapped  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'boxid')    AS boxid,
  JSONExtractString(if(op = 'd', before_data, after_data), 'name')     AS name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prpcode')   AS prpcode,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agtcode')   AS agtcode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'boxprefix') AS boxprefix,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bbf_code')  AS bbf_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'status')   AS status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'statusdate') AS statusdate,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'do_binder_clients_mapped'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
