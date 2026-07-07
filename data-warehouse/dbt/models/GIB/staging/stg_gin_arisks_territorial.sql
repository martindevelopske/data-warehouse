-- source: GIB.tq_gis.gin_arisks_territorial  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ater_code') AS ater_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ater_ipu_code') AS ater_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ater_territorial_limit') AS ater_territorial_limit,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ater_excess_amt') AS ater_excess_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ater_excess_minimum') AS ater_excess_minimum,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ater_premises') AS ater_premises,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ater_sum_insured') AS ater_sum_insured,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ater_qr_code') AS ater_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ater_qsr_code') AS ater_qsr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ater_maintain_period') AS ater_maintain_period,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ater_comm_period') AS ater_comm_period,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ater_test_period') AS ater_test_period,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ater_sub_contract') AS ater_sub_contract,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ater_nature_wrk') AS ater_nature_wrk,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ater_main_contr') AS ater_main_contr,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ater_principle') AS ater_principle,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ater_title') AS ater_title,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_arisks_territorial'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
