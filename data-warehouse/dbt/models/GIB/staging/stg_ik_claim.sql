-- source: GIB.tq_gis.ik_claim  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'prp_sht_desc') AS prp_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'client')   AS client,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policy')   AS policy,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdt')      AS pdt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'claims')    AS claims,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'year')      AS year,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'ik_claim'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
