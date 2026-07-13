-- source: COP.tq_crm.tqc_client_accounts  topic: COP_tq_crm_medium
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CLNA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'clna_code')) AS clna_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNA_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNA_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'clna_name')) AS clna_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNA_CLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CLNA_CLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'clna_clnt_code')) AS clna_clnt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNA_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNA_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'clna_created_by')) AS clna_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNA_DATE_CREATED'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNA_DATE_CREATED'), JSONExtractString(if(op = 'd', before_data, after_data), 'clna_date_created')) AS clna_date_created,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNA_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNA_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'clna_status')) AS clna_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNA_REMARKS'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNA_REMARKS'), JSONExtractString(if(op = 'd', before_data, after_data), 'clna_remarks')) AS clna_remarks,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNA_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNA_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'clna_wef')) AS clna_wef,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNA_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNA_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'clna_wet')) AS clna_wet,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNA_DIV_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CLNA_DIV_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'clna_div_code')) AS clna_div_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNA_CNT_TITLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNA_CNT_TITLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'clna_cnt_title')) AS clna_cnt_title,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNA_CNT_SMSNO'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNA_CNT_SMSNO'), JSONExtractString(if(op = 'd', before_data, after_data), 'clna_cnt_smsno')) AS clna_cnt_smsno,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNA_CNT_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNA_CNT_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'clna_cnt_name')) AS clna_cnt_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNA_CNT_EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNA_CNT_EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'clna_cnt_email')) AS clna_cnt_email,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNA_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNA_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'clna_sht_desc')) AS clna_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNA_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNA_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'clna_modified_by')) AS clna_modified_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNA_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNA_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'clna_modified_date')) AS clna_modified_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_medium
WHERE lower(source_table) = 'tqc_client_accounts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
