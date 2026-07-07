-- source: GIB.tq_gis.gin_quotation_slip_prod_sects  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsps_code') AS qsps_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsps_qsp_code') AS qsps_qsp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsps_sect_code') AS qsps_sect_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsps_covt_code') AS qsps_covt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsps_limit_amt') AS qsps_limit_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsps_prem_rate') AS qsps_prem_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsps_prem_amt') AS qsps_prem_amt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_quotation_slip_prod_sects'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
