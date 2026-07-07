-- source: GIB.tq_gis.ik_prem  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'sht_desc') AS sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'client')   AS client,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policy')   AS policy,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdt')      AS pdt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'premium')   AS premium,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'year')      AS year,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'ik_prem'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
