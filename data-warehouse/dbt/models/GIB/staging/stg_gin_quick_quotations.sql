-- source: GIB.tq_gis.gin_quick_quotations  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qqtn_code') AS qqtn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qqtn_date') AS qqtn_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qqtn_pro_code') AS qqtn_pro_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qqtn_pro_sht_desc') AS qqtn_pro_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qqtn_wef_date') AS qqtn_wef_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qqtn_wet_date') AS qqtn_wet_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qqtn_value') AS qqtn_value,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qqtn_scl_code') AS qqtn_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qqtn_covt_code') AS qqtn_covt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qqtn_covt_sht_desc') AS qqtn_covt_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qqtn_premium') AS qqtn_premium,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qqtn_bind_code') AS qqtn_bind_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qqtn_min_premium_used') AS qqtn_min_premium_used,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qqtn_fp')   AS qqtn_fp,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qqtn_com_rate') AS qqtn_com_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qqtn_sub_comm_rate') AS qqtn_sub_comm_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qqtn_annual_prem') AS qqtn_annual_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qqtn_comm_amt') AS qqtn_comm_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qqtn_sub_comm_amt') AS qqtn_sub_comm_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qqtn_fap')  AS qqtn_fap,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qqtn_agn_code') AS qqtn_agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qqtn_ncd_level') AS qqtn_ncd_level,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qqtn_sub_agn_code') AS qqtn_sub_agn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qqtn_ipu_property_id') AS qqtn_ipu_property_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qqtn_ipu_desc') AS qqtn_ipu_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qqtn_tcb_code') AS qqtn_tcb_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qqtn_clnt_ref') AS qqtn_clnt_ref,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qqtn_no')   AS qqtn_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qqtn_tot_premium') AS qqtn_tot_premium,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qqtn_cur_code') AS qqtn_cur_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_quick_quotations'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
