-- source: GIB.tq_gis.load_perils  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'id')        AS id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prl_code') AS prl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'peril_sht_desc') AS peril_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'description') AS description,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rsk_code') AS rsk_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sht_desc') AS sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'a_per_code') AS a_per_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'load_perils'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
