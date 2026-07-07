-- source: GIB.tq_gis.geminiaextrabal  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'accyear')   AS accyear,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'accmonth')  AS accmonth,
  JSONExtractString(if(op = 'd', before_data, after_data), 'acccode')  AS acccode,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'acctype')   AS acctype,
  JSONExtractString(if(op = 'd', before_data, after_data), 'accountname') AS accountname,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bal')       AS bal,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'geminiaextrabal'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
