-- source: GIB.tq_gis.ri_map  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'new_id')   AS new_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'arrangement') AS arrangement,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trt_type') AS trt_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'treaty_id') AS treaty_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'treaty_name') AS treaty_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'a_trs_sht_desc') AS a_trs_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'a_trs_code') AS a_trs_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'a_ta_sht_desc') AS a_ta_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'a_ta_code') AS a_ta_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'ri_map'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
