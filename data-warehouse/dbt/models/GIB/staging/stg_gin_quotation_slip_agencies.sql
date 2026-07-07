-- source: GIB.tq_gis.gin_quotation_slip_agencies  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsa_code')  AS qsa_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsa_quos_code') AS qsa_quos_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsa_agn_code') AS qsa_agn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qsa_agn_sht_desc') AS qsa_agn_sht_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_quotation_slip_agencies'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
