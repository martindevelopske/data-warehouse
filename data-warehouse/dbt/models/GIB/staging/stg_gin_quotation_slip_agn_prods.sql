-- source: GIB.tq_gis.gin_quotation_slip_agn_prods  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsap_code') AS qsap_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsap_qsa_code') AS qsap_qsa_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsap_qsp_code') AS qsap_qsp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsap_agn_code') AS qsap_agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsap_limit_amt') AS qsap_limit_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsap_prem_rate') AS qsap_prem_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsap_prem_amt') AS qsap_prem_amt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_quotation_slip_agn_prods'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
