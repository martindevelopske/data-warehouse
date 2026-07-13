-- source: COP.tq_crm.hte_tqc_ticket_modules  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')) AS rn_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tm_code')) AS tm_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TM_MAX_AUTHORIZATION_AMOUNT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TM_MAX_AUTHORIZATION_AMOUNT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tm_max_authorization_amount')) AS tm_max_authorization_amount,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TM_VERSION'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TM_VERSION'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tm_version')) AS tm_version,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TM_DESC_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'TM_DESC_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'tm_desc_description')) AS tm_desc_description,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TM_SHORT_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'TM_SHORT_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'tm_short_description')) AS tm_short_description,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'hte_tqc_ticket_modules'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
