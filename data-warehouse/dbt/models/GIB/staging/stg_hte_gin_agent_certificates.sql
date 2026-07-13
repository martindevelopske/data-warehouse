-- source: GIB.tq_gis.hte_gin_agent_certificates  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agc_agnt_agent_code') AS agc_agnt_agent_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agc_brn_code') AS agc_brn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agc_cert_from') AS agc_cert_from,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agc_cert_to') AS agc_cert_to,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agc_code')  AS agc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agc_cpa_code') AS agc_cpa_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agc_ct_code') AS agc_ct_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agc_last_printed_cert') AS agc_last_printed_cert,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agc_source_agn_code') AS agc_source_agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agc_brn_sht_desc') AS agc_brn_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agc_cer_lot_id') AS agc_cer_lot_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agc_current_stock') AS agc_current_stock,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'hte_gin_agent_certificates'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
