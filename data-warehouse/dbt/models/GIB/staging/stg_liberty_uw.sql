-- source: GIB.tq_gis.liberty_uw  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'subcl')    AS subcl,
  JSONExtractString(if(op = 'd', before_data, after_data), 'scl')      AS scl,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policy')   AS policy,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tob')      AS tob,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trndate')  AS trndate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'endno')    AS endno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ipucode')  AS ipucode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prop_id')  AS prop_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rskwef')   AS rskwef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rskwet')   AS rskwet,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'maxexposure') AS maxexposure,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'now_si')    AS now_si,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grsprem')   AS grsprem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'insured')   AS insured,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prp_dob')  AS prp_dob,
  JSONExtractString(if(op = 'd', before_data, after_data), 'business') AS business,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'liberty_uw'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
