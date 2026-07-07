-- source: GIB.tq_gis.cfc_new_agents_main  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'old_agtno') AS old_agtno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agtname')  AS agtname,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'new_agt_no') AS new_agt_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agthead')  AS agthead,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'new_agency_no') AS new_agency_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'cfc_new_agents_main'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
