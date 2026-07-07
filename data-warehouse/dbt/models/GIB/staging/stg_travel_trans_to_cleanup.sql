-- source: GIB.tq_gis.travel_trans_to_cleanup  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'batchno')   AS batchno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdt')      AS pdt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policy')   AS policy,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cnt')       AS cnt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agency')   AS agency,
  JSONExtractString(if(op = 'd', before_data, after_data), 'client')   AS client,
  JSONExtractString(if(op = 'd', before_data, after_data), 'curr')     AS curr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bcom')      AS bcom,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grsprem')   AS grsprem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'man')       AS man,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qst')       AS qst,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fst')       AS fst,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sst')       AS sst,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fac')       AS fac,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'own')       AS own,
  JSONExtractString(if(op = 'd', before_data, after_data), 'transdate') AS transdate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cleaned')  AS cleaned,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'travel_trans_to_cleanup'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
