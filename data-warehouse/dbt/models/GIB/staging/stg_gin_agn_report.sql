-- source: GIB.tq_gis.gin_agn_report  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rm_month_code') AS rm_month_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rm_month_name') AS rm_month_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'months')   AS months,
  JSONExtractString(if(op = 'd', before_data, after_data), 'yr')       AS yr,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mtran_client_type') AS mtran_client_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agn_name') AS agn_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agn_code')  AS agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtran_whtx') AS mtran_whtx,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'comm')      AS comm,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mtran_control_acc') AS mtran_control_acc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agn_postal_address') AS agn_postal_address,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_agn_report'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
