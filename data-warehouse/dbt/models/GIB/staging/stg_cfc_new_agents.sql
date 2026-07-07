-- source: GIB.tq_gis.cfc_new_agents  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'old_agtno') AS old_agtno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agtname')  AS agtname,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'new_agt_no') AS new_agt_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agt_agency_new') AS agt_agency_new,
  JSONExtractString(if(op = 'd', before_data, after_data), 'oldagtdotted') AS oldagtdotted,
  JSONExtractString(if(op = 'd', before_data, after_data), 'newagtdotted') AS newagtdotted,
  JSONExtractString(if(op = 'd', before_data, after_data), 'exit_date') AS exit_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'status_nov11') AS status_nov11,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'cfc_new_agents'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
