-- source: GIB.tq_gis.temp_state  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'ggtno')    AS ggtno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tob')      AS tob,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ty')       AS ty,
  JSONExtractString(if(op = 'd', before_data, after_data), 'accode')   AS accode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policy')   AS policy,
  JSONExtractString(if(op = 'd', before_data, after_data), 'endno')    AS endno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prem')      AS prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tl')        AS tl,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sd')        AS sd,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ext')       AS ext,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bcom')      AS bcom,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wht')       AS wht,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'temp_state'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
