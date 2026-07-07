-- source: GIB.tq_gis.liberty_clm  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'scl')      AS scl,
  JSONExtractString(if(op = 'd', before_data, after_data), 'claim_no') AS claim_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policy')   AS policy,
  JSONExtractString(if(op = 'd', before_data, after_data), 'endno')    AS endno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'insured')   AS insured,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prop_id')  AS prop_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ipucode')   AS ipucode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lossdt')   AS lossdt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'advdate')  AS advdate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'outsgrs')   AS outsgrs,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pdtdgrs')   AS pdtdgrs,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'incgrs')    AS incgrs,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'liberty_clm'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
