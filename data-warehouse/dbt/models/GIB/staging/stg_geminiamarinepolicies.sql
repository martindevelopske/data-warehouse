-- source: GIB.tq_gis.geminiamarinepolicies  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'oldpolicyno') AS oldpolicyno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tqpolicyno') AS tqpolicyno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prodshtdesc') AS prodshtdesc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'productcode') AS productcode,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tq_pro_code') AS tq_pro_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tq_pro_sht_desc') AS tq_pro_sht_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'geminiamarinepolicies'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
