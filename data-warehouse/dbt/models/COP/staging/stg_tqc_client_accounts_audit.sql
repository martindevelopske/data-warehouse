-- source: COP.tq_crm.tqc_client_accounts_audit  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNAA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CLNAA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'clnaa_code')) AS clnaa_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CLNA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'clna_code')) AS clna_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNA_SHT_DESC_OLD'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNA_SHT_DESC_OLD'), JSONExtractString(if(op = 'd', before_data, after_data), 'clna_sht_desc_old')) AS clna_sht_desc_old,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNA_SHT_DESC_NEW'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNA_SHT_DESC_NEW'), JSONExtractString(if(op = 'd', before_data, after_data), 'clna_sht_desc_new')) AS clna_sht_desc_new,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNA_NAME_OLD'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNA_NAME_OLD'), JSONExtractString(if(op = 'd', before_data, after_data), 'clna_name_old')) AS clna_name_old,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNA_NAME_NEW'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNA_NAME_NEW'), JSONExtractString(if(op = 'd', before_data, after_data), 'clna_name_new')) AS clna_name_new,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNA_STATUS_OLD'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNA_STATUS_OLD'), JSONExtractString(if(op = 'd', before_data, after_data), 'clna_status_old')) AS clna_status_old,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNA_STATUS_NEW'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNA_STATUS_NEW'), JSONExtractString(if(op = 'd', before_data, after_data), 'clna_status_new')) AS clna_status_new,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNA_REMARKS_OLD'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNA_REMARKS_OLD'), JSONExtractString(if(op = 'd', before_data, after_data), 'clna_remarks_old')) AS clna_remarks_old,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNA_REMARKS_NEW'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNA_REMARKS_NEW'), JSONExtractString(if(op = 'd', before_data, after_data), 'clna_remarks_new')) AS clna_remarks_new,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNA_WEF_OLD'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNA_WEF_OLD'), JSONExtractString(if(op = 'd', before_data, after_data), 'clna_wef_old')) AS clna_wef_old,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNA_WEF_NEW'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNA_WEF_NEW'), JSONExtractString(if(op = 'd', before_data, after_data), 'clna_wef_new')) AS clna_wef_new,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNA_WET_OLD'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNA_WET_OLD'), JSONExtractString(if(op = 'd', before_data, after_data), 'clna_wet_old')) AS clna_wet_old,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNA_WET_NEW'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNA_WET_NEW'), JSONExtractString(if(op = 'd', before_data, after_data), 'clna_wet_new')) AS clna_wet_new,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNA_DIV_CODE_OLD'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CLNA_DIV_CODE_OLD'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'clna_div_code_old')) AS clna_div_code_old,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNA_DIV_CODE_NEW'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CLNA_DIV_CODE_NEW'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'clna_div_code_new')) AS clna_div_code_new,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNAA_OPERATION'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNAA_OPERATION'), JSONExtractString(if(op = 'd', before_data, after_data), 'clnaa_operation')) AS clnaa_operation,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNAA_OPERATION_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNAA_OPERATION_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'clnaa_operation_date')) AS clnaa_operation_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNAA_OPERATION_DONE_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNAA_OPERATION_DONE_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'clnaa_operation_done_by')) AS clnaa_operation_done_by,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_client_accounts_audit'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
