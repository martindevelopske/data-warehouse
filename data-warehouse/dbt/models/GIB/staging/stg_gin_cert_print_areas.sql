-- source: GIB.tq_gis.gin_cert_print_areas  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpa_code')  AS cpa_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpa_ctc_code') AS cpa_ctc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpa_brn_code') AS cpa_brn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cpa_name') AS cpa_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cpa_sht_desc') AS cpa_sht_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_cert_print_areas'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
