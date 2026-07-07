-- source: GIB.tq_gis.gin_feedbacks  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fbk_id')    AS fbk_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fbk_qst_code') AS fbk_qst_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fbk_qst_rating') AS fbk_qst_rating,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fbk_clnt_code') AS fbk_clnt_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_feedbacks'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
