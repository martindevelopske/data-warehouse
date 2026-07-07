-- source: CRM.tq_crm.tqc_ports  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'port_code') AS port_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'port_country_iso3') AS port_country_iso3,
  JSONExtractString(if(op = 'd', before_data, after_data), 'port_name') AS port_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'port_country_iso') AS port_country_iso,
  JSONExtractString(if(op = 'd', before_data, after_data), 'port_type') AS port_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'port_sht_desc') AS port_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'port_country_id') AS port_country_id,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_ports'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
