-- source: GIB.tq_gis.gin_quotation_slip_risk_sects  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsrs_code') AS qsrs_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsrs_qsr_code') AS qsrs_qsr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsrs_sect_code') AS qsrs_sect_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsrs_qsp_code') AS qsrs_qsp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsrs_quos_code') AS qsrs_quos_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsrs_limit_amt') AS qsrs_limit_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsrs_prem_rate') AS qsrs_prem_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsrs_prem_amt') AS qsrs_prem_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qsrs_sect_sht_desc') AS qsrs_sect_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qsrs_sect_desc') AS qsrs_sect_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsrs_row_num') AS qsrs_row_num,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsrs_free_limit') AS qsrs_free_limit,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qsrs_compute') AS qsrs_compute,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsrs_calc_group') AS qsrs_calc_group,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsrs_multiplier_div_factor') AS qsrs_multiplier_div_factor,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsrs_multiplier_rate') AS qsrs_multiplier_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsrs_rate_div_factor') AS qsrs_rate_div_factor,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qsrs_rate_type') AS qsrs_rate_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsrs_min_premium') AS qsrs_min_premium,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qsrs_sect_type') AS qsrs_sect_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_quotation_slip_risk_sects'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
