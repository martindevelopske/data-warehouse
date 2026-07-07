-- source: GIB.tq_gis.tqc_sys_processes18102019  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sprc_code') AS sprc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sprc_sys_code') AS sprc_sys_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sprc_process') AS sprc_process,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sprc_bpm_id') AS sprc_bpm_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sprc_sht_desc') AS sprc_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sprc_jpdl_desc') AS sprc_jpdl_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sprc_visible') AS sprc_visible,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'tqc_sys_processes18102019'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
