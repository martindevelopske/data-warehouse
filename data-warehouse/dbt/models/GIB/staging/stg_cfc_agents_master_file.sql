-- source: GIB.tq_gis.cfc_agents_master_file  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'agent_no') AS agent_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agent_name') AS agent_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agent_new_no') AS agent_new_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agent_status') AS agent_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agent_status_date') AS agent_status_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agent_pin_no') AS agent_pin_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agent_gis_agnt_code') AS agent_gis_agnt_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'cfc_agents_master_file'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
