-- source: GIB.tq_gis.load_summon  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'claim_number') AS claim_number,
  JSONExtractString(if(op = 'd', before_data, after_data), 'case_number') AS case_number,
  JSONExtractString(if(op = 'd', before_data, after_data), 'plaintiff') AS plaintiff,
  JSONExtractString(if(op = 'd', before_data, after_data), 'defendant') AS defendant,
  JSONExtractString(if(op = 'd', before_data, after_data), 'filed_by') AS filed_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'date_allocated') AS date_allocated,
  JSONExtractString(if(op = 'd', before_data, after_data), 'person_allocated') AS person_allocated,
  JSONExtractString(if(op = 'd', before_data, after_data), 'date_dealt_with') AS date_dealt_with,
  JSONExtractString(if(op = 'd', before_data, after_data), 'advocate_appointed') AS advocate_appointed,
  JSONExtractString(if(op = 'd', before_data, after_data), 'nature_of_case') AS nature_of_case,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'reserve')   AS reserve,
  JSONExtractString(if(op = 'd', before_data, after_data), 'input_in_dms') AS input_in_dms,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pk')        AS pk,
  JSONExtractString(if(op = 'd', before_data, after_data), 'loaded')   AS loaded,
  JSONExtractString(if(op = 'd', before_data, after_data), 'error')    AS error,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'load_summon'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
