-- source: GIB.tq_gis.load_mick_claim_back  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'claimno')  AS claimno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'polno')    AS polno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'client')   AS client,
  JSONExtractString(if(op = 'd', before_data, after_data), 'a_ipu_id') AS a_ipu_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'a_pro_sht_desc') AS a_pro_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dateofaccident') AS dateofaccident,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dateclaimnotified') AS dateclaimnotified,
  JSONExtractString(if(op = 'd', before_data, after_data), 'peril')    AS peril,
  JSONExtractString(if(op = 'd', before_data, after_data), 'description') AS description,
  JSONExtractString(if(op = 'd', before_data, after_data), 'a_cur_symbol') AS a_cur_symbol,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'osextodate') AS osextodate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'paidextodate') AS paidextodate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'salvagetodate') AS salvagetodate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'recoveredtodate') AS recoveredtodate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'facre')     AS facre,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'kenyare')   AS kenyare,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'retention') AS retention,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qst')       AS qst,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fstsup')    AS fstsup,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'secsup')    AS secsup,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'facreob')   AS facreob,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xol')       AS xol,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'load_mick_claim_back'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
