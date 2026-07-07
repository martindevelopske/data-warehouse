-- source: GIB.tq_gis.gin_accumulations  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'accs_code') AS accs_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'accs_sza_code') AS accs_sza_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'accs_sza_sht_desc') AS accs_sza_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'accs_pro_code') AS accs_pro_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'accs_scl_code') AS accs_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'accs_quz_code') AS accs_quz_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'accs_quz_sht_desc') AS accs_quz_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'accs_si_amount') AS accs_si_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'accs_premium') AS accs_premium,
  JSONExtractString(if(op = 'd', before_data, after_data), 'accs_pro_sht_desc') AS accs_pro_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'accs_year') AS accs_year,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'accs_month') AS accs_month,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'accs_comp_net_ret_si') AS accs_comp_net_ret_si,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'accs_comp_gross_ret_si') AS accs_comp_gross_ret_si,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'accs_comp_net_ret_prem') AS accs_comp_net_ret_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'accs_comp_gross_ret_prem') AS accs_comp_gross_ret_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'accs_madatory_trt') AS accs_madatory_trt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'accs_madatory_prem') AS accs_madatory_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'accs_prop_treaties_si') AS accs_prop_treaties_si,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'accs_prop_treaties_prem') AS accs_prop_treaties_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'accs_facre_si') AS accs_facre_si,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'accs_facre_prem') AS accs_facre_prem,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_accumulations'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
