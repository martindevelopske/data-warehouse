-- source: GIB.tq_gis.gin_agency_exempt_accounts  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'aea_code')  AS aea_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'aea_gae_code') AS aea_gae_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'aea_agn_code') AS aea_agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'aea_prp_code') AS aea_prp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aea_cert_exp_notify') AS aea_cert_exp_notify,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aea_canc_due_notify') AS aea_canc_due_notify,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aea_auto_canc') AS aea_auto_canc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_agency_exempt_accounts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
