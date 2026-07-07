-- source: GIB.tq_gis.tied_agent_managers  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'tied_to')  AS tied_to,
  JSONExtractString(if(op = 'd', before_data, after_data), 'manageagency') AS manageagency,
  JSONExtractString(if(op = 'd', before_data, after_data), 'unitmanager') AS unitmanager,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agencyno') AS agencyno,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'tied_agent_managers'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
