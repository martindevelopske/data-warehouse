-- source: GIB.tq_gis.heritage_subcl_covt_sects  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'heri')      AS heri,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'scl_code')  AS scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'scl_desc') AS scl_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sclcovt_covt_code') AS sclcovt_covt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sclcovt_covt_sht_desc') AS sclcovt_covt_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sect_code') AS sect_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sect_sht_desc') AS sect_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sect_desc') AS sect_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'scl_coden') AS scl_coden,
  JSONExtractString(if(op = 'd', before_data, after_data), 'scl_descn') AS scl_descn,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sclcovt_covt_coden') AS sclcovt_covt_coden,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sclcovt_covt_sht_descn') AS sclcovt_covt_sht_descn,
  JSONExtractString(if(op = 'd', before_data, after_data), 'new_sect') AS new_sect,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'heritage_subcl_covt_sects'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
