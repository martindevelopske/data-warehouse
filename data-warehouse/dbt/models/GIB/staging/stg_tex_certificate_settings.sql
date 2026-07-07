-- source: GIB.tq_gis.tex_certificate_settings  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dcs_code')  AS dcs_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dcs_cancellation_url') AS dcs_cancellation_url,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dcs_issuance_url') AS dcs_issuance_url,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dcs_validation_url') AS dcs_validation_url,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dcs_agent_id') AS dcs_agent_id,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'tex_certificate_settings'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
