-- source: GIB.tq_gis.gin_accumulation_dtls  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'accsdt_code') AS accsdt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'accsdt_sza_code') AS accsdt_sza_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'accsdt_sza_sht_desc') AS accsdt_sza_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'accsdt_pro_code') AS accsdt_pro_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'accsdt_pro_sht_desc') AS accsdt_pro_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'accsdt_scl_code') AS accsdt_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'accsdt_quz_code') AS accsdt_quz_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'accsdt_quz_sht_desc') AS accsdt_quz_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'accsdt_si_amount') AS accsdt_si_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'accsdt_premium') AS accsdt_premium,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'accsdt_pol_batch_no') AS accsdt_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'accsdt_pol_policy_no') AS accsdt_pol_policy_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'accsdt_tran_no') AS accsdt_tran_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'accsdt_ipu_code') AS accsdt_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'accsdt_sect_code') AS accsdt_sect_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'accsdt_year') AS accsdt_year,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'accsdt_month') AS accsdt_month,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_accumulation_dtls'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
