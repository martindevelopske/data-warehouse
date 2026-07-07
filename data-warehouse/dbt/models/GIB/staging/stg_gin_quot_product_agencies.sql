-- source: GIB.tq_gis.gin_quot_product_agencies  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qpa_code')  AS qpa_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qpa_qp_code') AS qpa_qp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qpa_agn_code') AS qpa_agn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qpa_agn_sht_desc') AS qpa_agn_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qpa_status') AS qpa_status,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_quot_product_agencies'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
