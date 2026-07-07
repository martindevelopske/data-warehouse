-- source: GIB.tq_gis.union_policies_usbs_locations  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sn')        AS sn,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policyno') AS policyno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'endorsno') AS endorsno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'transtype') AS transtype,
  JSONExtractString(if(op = 'd', before_data, after_data), 'classes')  AS classes,
  JSONExtractString(if(op = 'd', before_data, after_data), 'drcrno')   AS drcrno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'insured')  AS insured,
  JSONExtractString(if(op = 'd', before_data, after_data), 'intermediary') AS intermediary,
  JSONExtractString(if(op = 'd', before_data, after_data), 'coverperiod') AS coverperiod,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'suminsured') AS suminsured,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'premium')   AS premium,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'commission') AS commission,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vat')       AS vat,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'orc')       AS orc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'newsbu')   AS newsbu,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spoke')    AS spoke,
  JSONExtractString(if(op = 'd', before_data, after_data), 'coveragearea') AS coveragearea,
  JSONExtractString(if(op = 'd', before_data, after_data), 'locations') AS locations,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'coverageid') AS coverageid,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'locationid') AS locationid,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'batchno')   AS batchno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'loaded')   AS loaded,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'union_policies_usbs_locations'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
