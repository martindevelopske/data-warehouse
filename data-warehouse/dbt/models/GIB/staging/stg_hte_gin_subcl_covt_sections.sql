-- source: GIB.tq_gis.hte_gin_subcl_covt_sections  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'scvts_mandatory') AS scvts_mandatory,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'scvts_calc_group') AS scvts_calc_group,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'scvts_code') AS scvts_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'scvts_covt_code') AS scvts_covt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'scvts_order') AS scvts_order,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'scvts_scl_code') AS scvts_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'scvts_sclcovt_code') AS scvts_sclcovt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'scvts_sect_code') AS scvts_sect_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'scvts_covt_sht_desc') AS scvts_covt_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'scvts_sect_sht_desc') AS scvts_sect_sht_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'hte_gin_subcl_covt_sections'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
