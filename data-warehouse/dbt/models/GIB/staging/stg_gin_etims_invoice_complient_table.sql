-- source: GIB.tq_gis.gin_etims_invoice_complient_table  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ect_code')  AS ect_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ect_qr_code') AS ect_qr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ect_qr_url_link') AS ect_qr_url_link,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ect_consent_accepted') AS ect_consent_accepted,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ect_consent_update_date') AS ect_consent_update_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ect_approved') AS ect_approved,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ect_approved_date') AS ect_approved_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ect_copdt_code') AS ect_copdt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ect_agn_code') AS ect_agn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ect_url_sent_link_date') AS ect_url_sent_link_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ect_decline_reason') AS ect_decline_reason,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_etims_invoice_complient_table'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
