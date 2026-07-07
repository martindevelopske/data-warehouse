-- source: GIB.tq_gis.gin_agency_exemptions  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gae_code')  AS gae_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gae_account_type') AS gae_account_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gae_agn_code') AS gae_agn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gae_agn_sht_desc') AS gae_agn_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gae_agn_name') AS gae_agn_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gae_cert_exp_notify') AS gae_cert_exp_notify,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gae_canc_due_notify') AS gae_canc_due_notify,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gae_auto_canc') AS gae_auto_canc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gae_cc_eternal') AS gae_cc_eternal,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gae_cc_email') AS gae_cc_email,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_agency_exemptions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
