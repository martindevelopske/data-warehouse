-- source: GIB.tq_gis.pa_policy_cleanup5  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'policyno') AS policyno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agent')    AS agent,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntid')   AS clntid,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnt')     AS clnt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'premamt')   AS premamt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'allocamt')  AS allocamt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'regamt')    AS regamt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'diffamt')   AS diffamt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'transyr')  AS transyr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'transuwyr') AS transuwyr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'curruwy')   AS curruwy,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cnt')       AS cnt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'regfact')   AS regfact,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'adjamt')    AS adjamt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'batchno')   AS batchno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cleaned')  AS cleaned,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'newbatch')  AS newbatch,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prem')      AS prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prev_batch_no') AS prev_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'code')      AS code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'pa_policy_cleanup5'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
