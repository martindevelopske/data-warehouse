-- source: GIB.tq_gis.gin_quotation_slip_products  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsp_code')  AS qsp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsp_pro_code') AS qsp_pro_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsp_quos_code') AS qsp_quos_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qsp_pro_sht_desc') AS qsp_pro_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qsp_status') AS qsp_status,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_quotation_slip_products'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
