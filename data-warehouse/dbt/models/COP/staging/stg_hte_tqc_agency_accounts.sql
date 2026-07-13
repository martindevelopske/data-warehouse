-- source: COP.tq_crm.hte_tqc_agency_accounts  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')) AS rn_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGA_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AGA_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'aga_agn_code')) AS aga_agn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AGA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'aga_code')) AS aga_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGA_DATE_CREATED'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGA_DATE_CREATED'), JSONExtractString(if(op = 'd', before_data, after_data), 'aga_date_created')) AS aga_date_created,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGA_DIV_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AGA_DIV_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'aga_div_code')) AS aga_div_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGA_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGA_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'aga_modified_date')) AS aga_modified_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGA_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGA_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'aga_wef')) AS aga_wef,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGA_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGA_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'aga_wet')) AS aga_wet,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGA_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGA_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'aga_created_by')) AS aga_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGA_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGA_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'aga_modified_by')) AS aga_modified_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGA_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGA_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'aga_name')) AS aga_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGA_REMARKS'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGA_REMARKS'), JSONExtractString(if(op = 'd', before_data, after_data), 'aga_remarks')) AS aga_remarks,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGA_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGA_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'aga_sht_desc')) AS aga_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGA_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGA_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'aga_status')) AS aga_status,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'hte_tqc_agency_accounts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
