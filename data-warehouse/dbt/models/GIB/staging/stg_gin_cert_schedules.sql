-- source: GIB.tq_gis.gin_cert_schedules  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'cs_schedule_no') AS cs_schedule_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cs_agnt_sht_desc') AS cs_agnt_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cs_brn_code') AS cs_brn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cs_brn_sht') AS cs_brn_sht,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cs_receive_date') AS cs_receive_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cs_upload_date') AS cs_upload_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cs_recv_by') AS cs_recv_by,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cs_agnt_agent_code') AS cs_agnt_agent_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cs_agc_code') AS cs_agc_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_cert_schedules'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
