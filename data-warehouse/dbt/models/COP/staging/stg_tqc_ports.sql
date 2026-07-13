-- source: COP.tq_crm.tqc_ports  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'PORT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'PORT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'port_code')) AS port_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PORT_COUNTRY_ISO3'), JSONExtractString(if(op = 'd', before_data, after_data), 'PORT_COUNTRY_ISO3'), JSONExtractString(if(op = 'd', before_data, after_data), 'port_country_iso3')) AS port_country_iso3,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PORT_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'PORT_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'port_name')) AS port_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PORT_COUNTRY_ISO'), JSONExtractString(if(op = 'd', before_data, after_data), 'PORT_COUNTRY_ISO'), JSONExtractString(if(op = 'd', before_data, after_data), 'port_country_iso')) AS port_country_iso,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PORT_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'PORT_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'port_type')) AS port_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PORT_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'PORT_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'port_sht_desc')) AS port_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PORT_COUNTRY_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'PORT_COUNTRY_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'port_country_id')) AS port_country_id,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_ports'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
