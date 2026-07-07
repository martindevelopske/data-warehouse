-- source: GIB.tq_gis.gin_bpm_task_pointsbk  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tbtp_code') AS tbtp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tbtp_sprc_code') AS tbtp_sprc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tptp_desc') AS tptp_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tptp_sht_desc') AS tptp_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tptp_sys_code') AS tptp_sys_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_bpm_task_pointsbk'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
