-- source: GIB.tq_gis.gin_car_site_dtls  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gcsd_code') AS gcsd_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcsd_title') AS gcsd_title,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcsd_site') AS gcsd_site,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcsd_principle') AS gcsd_principle,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcsd_nature_wrk') AS gcsd_nature_wrk,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcsd_main_contr') AS gcsd_main_contr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gcsd_ipu_code') AS gcsd_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcsd_sub_contract') AS gcsd_sub_contract,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gcsd_excess_minimum') AS gcsd_excess_minimum,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcsd_excess_amt') AS gcsd_excess_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcsd_test_prd') AS gcsd_test_prd,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcsd_main_prd') AS gcsd_main_prd,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcsd_comm_prd') AS gcsd_comm_prd,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gcsd_qsr_code') AS gcsd_qsr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gcsd_qr_code') AS gcsd_qr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcsd_tpl') AS gcsd_tpl,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_car_site_dtls'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
