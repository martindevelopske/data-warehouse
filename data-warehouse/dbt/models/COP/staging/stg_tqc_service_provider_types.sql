-- source: COP.tq_crm.tqc_service_provider_types  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'spt_code')) AS spt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPT_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPT_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'spt_sht_desc')) AS spt_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPT_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPT_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'spt_name')) AS spt_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPT_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPT_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'spt_status')) AS spt_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPT_WHTX_RATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPT_WHTX_RATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'spt_whtx_rate')) AS spt_whtx_rate,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPT_VAT_RATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPT_VAT_RATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'spt_vat_rate')) AS spt_vat_rate,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPT_SUFFIXES'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPT_SUFFIXES'), JSONExtractString(if(op = 'd', before_data, after_data), 'spt_suffixes')) AS spt_suffixes,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACT_NEXT_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'ACT_NEXT_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'act_next_no')) AS act_next_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACT_SERIAL_FORMAT'), JSONExtractString(if(op = 'd', before_data, after_data), 'ACT_SERIAL_FORMAT'), JSONExtractString(if(op = 'd', before_data, after_data), 'act_serial_format')) AS act_serial_format,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPT_SERIAL_FORMAT'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPT_SERIAL_FORMAT'), JSONExtractString(if(op = 'd', before_data, after_data), 'spt_serial_format')) AS spt_serial_format,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPT_NEXT_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPT_NEXT_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'spt_next_no')) AS spt_next_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPT_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPT_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'spt_created_by')) AS spt_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPT_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPT_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'spt_created_date')) AS spt_created_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPT_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPT_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'spt_modified_by')) AS spt_modified_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPT_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPT_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'spt_modified_date')) AS spt_modified_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPT_CATEGORY'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPT_CATEGORY'), JSONExtractString(if(op = 'd', before_data, after_data), 'spt_category')) AS spt_category,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_service_provider_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
