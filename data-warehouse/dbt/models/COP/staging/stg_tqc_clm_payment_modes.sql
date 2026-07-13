-- source: COP.tq_crm.tqc_clm_payment_modes  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'CPM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CPM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpm_code')) AS cpm_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CPM_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'CPM_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'cpm_sht_desc')) AS cpm_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CPM_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'CPM_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'cpm_desc')) AS cpm_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CPM_REMARKS'), JSONExtractString(if(op = 'd', before_data, after_data), 'CPM_REMARKS'), JSONExtractString(if(op = 'd', before_data, after_data), 'cpm_remarks')) AS cpm_remarks,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CPM_MIN_AMT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CPM_MIN_AMT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpm_min_amt')) AS cpm_min_amt,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CPM_MAX_AMT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CPM_MAX_AMT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpm_max_amt')) AS cpm_max_amt,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CPM_DEFAULT'), JSONExtractString(if(op = 'd', before_data, after_data), 'CPM_DEFAULT'), JSONExtractString(if(op = 'd', before_data, after_data), 'cpm_default')) AS cpm_default,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CPM_COM_MIN_AMT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CPM_COM_MIN_AMT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpm_com_min_amt')) AS cpm_com_min_amt,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CPM_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CPM_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpm_org_code')) AS cpm_org_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_clm_payment_modes'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
