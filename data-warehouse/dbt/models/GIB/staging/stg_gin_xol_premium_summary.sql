-- source: GIB.tq_gis.gin_xol_premium_summary  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xps_code')  AS xps_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xps_scl_code') AS xps_scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xps_policy_no') AS xps_policy_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xps_gross_prem') AS xps_gross_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xps_prop_trt_prem') AS xps_prop_trt_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xps_net_retention_prem') AS xps_net_retention_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xps_year')  AS xps_year,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xps_date') AS xps_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xps_xas_code') AS xps_xas_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xps_ggt_trans_no') AS xps_ggt_trans_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xps_xols_code') AS xps_xols_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_xol_premium_summary'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
