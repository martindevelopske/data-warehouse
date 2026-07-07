-- source: GIB.tq_gis.gin_sus_pol_sec_perils  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpsp_per_code') AS gpsp_per_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpsp_per_sht_desc') AS gpsp_per_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpsp_sec_sect_code') AS gpsp_sec_sect_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpsp_sect_sht_desc') AS gpsp_sect_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpsp_sec_scl_code') AS gpsp_sec_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpsp_ipp_code') AS gpsp_ipp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpsp_ipu_code') AS gpsp_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpsp_limit_amt') AS gpsp_limit_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpsp_excess_amt') AS gpsp_excess_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gsps_min_excess_amt') AS gsps_min_excess_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsps_excess_calc_type') AS gsps_excess_calc_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gsps_excess_percentage') AS gsps_excess_percentage,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_sus_pol_sec_perils'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
