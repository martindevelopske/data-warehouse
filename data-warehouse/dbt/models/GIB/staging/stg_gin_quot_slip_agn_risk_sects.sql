-- source: GIB.tq_gis.gin_quot_slip_agn_risk_sects  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsars_code') AS qsars_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsars_qsra_code') AS qsars_qsra_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsars_qsrs_code') AS qsars_qsrs_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsars_qsr_code') AS qsars_qsr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsars_sect_code') AS qsars_sect_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsars_qsp_code') AS qsars_qsp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsars_quos_code') AS qsars_quos_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsars_limit_amt') AS qsars_limit_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsars_prem_rate') AS qsars_prem_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsars_prem_amt') AS qsars_prem_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qsars_sect_desc') AS qsars_sect_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qsars_sect_sht_desc') AS qsars_sect_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsars_row_num') AS qsars_row_num,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsars_free_limit') AS qsars_free_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsars_min_premium') AS qsars_min_premium,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qsars_compute') AS qsars_compute,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsars_calc_group') AS qsars_calc_group,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsars_multiplier_div_factor') AS qsars_multiplier_div_factor,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsars_multiplier_rate') AS qsars_multiplier_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsars_rate_div_factor') AS qsars_rate_div_factor,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qsars_rate_type') AS qsars_rate_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qsars_sect_type') AS qsars_sect_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qsars_si_limit_type') AS qsars_si_limit_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsars_si_rate') AS qsars_si_rate,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_quot_slip_agn_risk_sects'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
