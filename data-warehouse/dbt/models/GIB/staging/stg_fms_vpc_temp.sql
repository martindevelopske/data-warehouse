-- source: GIB.tq_gis.fms_vpc_temp  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'vcb_dt')   AS vcb_dt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vpc_no')    AS vpc_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vgl_ref')  AS vgl_ref,
  JSONExtractString(if(op = 'd', before_data, after_data), 'narrative') AS narrative,
  JSONExtractString(if(op = 'd', before_data, after_data), 'description') AS description,
  JSONExtractString(if(op = 'd', before_data, after_data), 'brnch')    AS brnch,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bal')       AS bal,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'fms_vpc_temp'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
