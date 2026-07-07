-- source: GIB.tq_gis.gin_quot_slip_risk_agencies  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsra_code') AS qsra_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsra_qsr_code') AS qsra_qsr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsra_qspa_code') AS qsra_qspa_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qsra_excess') AS qsra_excess,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsra_limit_amt') AS qsra_limit_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsra_prem_rate') AS qsra_prem_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsra_prem_amt') AS qsra_prem_amt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_quot_slip_risk_agencies'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
