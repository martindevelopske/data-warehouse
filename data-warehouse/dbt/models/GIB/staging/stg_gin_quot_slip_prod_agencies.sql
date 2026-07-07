-- source: GIB.tq_gis.gin_quot_slip_prod_agencies  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qspa_code') AS qspa_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qspa_quos_code') AS qspa_quos_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qspa_agn_code') AS qspa_agn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qspa_agn_sht_desc') AS qspa_agn_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qspa_qsp_code') AS qspa_qsp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qspa_selected') AS qspa_selected,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qspa_remarks') AS qspa_remarks,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_quot_slip_prod_agencies'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
