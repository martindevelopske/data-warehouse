-- source: GIB.tq_gis.gin_court_case_claimants  topic: GIB_tq_gis_low
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gccc_code') AS gccc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gccc_gcc_code') AS gccc_gcc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gccc_date') AS gccc_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gccc_reg_clmt_code') AS gccc_reg_clmt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcc_clmt_name') AS gcc_clmt_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gccc_clmt_name') AS gccc_clmt_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gccc_advocate_handling') AS gccc_advocate_handling,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gccc_advocate_address') AS gccc_advocate_address,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gccc_cld_code') AS gccc_cld_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gcc_clmp_code') AS gcc_clmp_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_low
WHERE source_table = 'gin_court_case_claimants'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
