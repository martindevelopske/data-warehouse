-- source: GIB.tq_gis.gin_temp_agents  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agn_code')  AS agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'act_code')  AS act_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'account_type') AS account_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'account_code') AS account_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'account_name') AS account_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'account_email') AS account_email,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_temp_agents'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
