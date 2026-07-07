-- source: GIB.tq_gis.gin_schedule_layout  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gsch_code') AS gsch_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gsch_pro_code') AS gsch_pro_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsch_col1') AS gsch_col1,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsch_col2') AS gsch_col2,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsch_col3') AS gsch_col3,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsch_col4') AS gsch_col4,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsch_col5') AS gsch_col5,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsch_col6') AS gsch_col6,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsch_col7') AS gsch_col7,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsch_col8') AS gsch_col8,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsch_col9') AS gsch_col9,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsch_col10') AS gsch_col10,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsch_col11') AS gsch_col11,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsch_col12') AS gsch_col12,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsch_col13') AS gsch_col13,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsch_col14') AS gsch_col14,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsch_col15') AS gsch_col15,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsch_col16') AS gsch_col16,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsch_col17') AS gsch_col17,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsch_col18') AS gsch_col18,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsch_col19') AS gsch_col19,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsch_col20') AS gsch_col20,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_schedule_layout'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
