-- source: GIB.tq_gis.pre_deal_2010  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'policy')   AS policy,
  JSONExtractString(if(op = 'd', before_data, after_data), 'status_desc') AS status_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'pre_deal_2010'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
