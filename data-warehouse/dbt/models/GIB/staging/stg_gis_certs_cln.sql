-- source: GIB.tq_gis.gis_certs_cln  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cert_no')   AS cert_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'errormsg') AS errormsg,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gis_certs_cln'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
