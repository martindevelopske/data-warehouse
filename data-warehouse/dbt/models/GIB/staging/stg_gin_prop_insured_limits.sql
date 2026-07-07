-- source: GIB.tq_gis.gin_prop_insured_limits  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pril_code') AS pril_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pril_ipp_code') AS pril_ipp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pril_sect_code') AS pril_sect_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pril_sect_sht_desc') AS pril_sect_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pril_row_num') AS pril_row_num,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pril_calc_group') AS pril_calc_group,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pril_limit_amt') AS pril_limit_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pril_prem_rate') AS pril_prem_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pril_prem_amt') AS pril_prem_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pril_rate_type') AS pril_rate_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pril_rate_desc') AS pril_rate_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pril_sect_type') AS pril_sect_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pril_sect_excess_detail') AS pril_sect_excess_detail,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pril_original_prem_rate') AS pril_original_prem_rate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pril_rate_change_remarks') AS pril_rate_change_remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pril_change_done_by') AS pril_change_done_by,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pril_min_premium') AS pril_min_premium,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_prop_insured_limits'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
