-- source: GIB.tq_gis.load_judgement  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'claim_number') AS claim_number,
  JSONExtractString(if(op = 'd', before_data, after_data), 'case_number') AS case_number,
  JSONExtractString(if(op = 'd', before_data, after_data), 'plaintiff') AS plaintiff,
  JSONExtractString(if(op = 'd', before_data, after_data), 'defendant') AS defendant,
  JSONExtractString(if(op = 'd', before_data, after_data), 'date_allocated') AS date_allocated,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ay_lapse_date') AS ay_lapse_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'person_allocated') AS person_allocated,
  JSONExtractString(if(op = 'd', before_data, after_data), 'nature_of_case') AS nature_of_case,
  JSONExtractString(if(op = 'd', before_data, after_data), 'date_dealt_wi') AS date_dealt_wi,
  JSONExtractString(if(op = 'd', before_data, after_data), 'action_taken') AS action_taken,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dms_uploaded') AS dms_uploaded,
  JSONExtractString(if(op = 'd', before_data, after_data), 'date_paid') AS date_paid,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'amount_paid') AS amount_paid,
  JSONExtractString(if(op = 'd', before_data, after_data), 'advocate_paid') AS advocate_paid,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'costs')     AS costs,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'legal_fees_paid') AS legal_fees_paid,
  JSONExtractString(if(op = 'd', before_data, after_data), 'our_advocate') AS our_advocate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'load')     AS load,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pk')        AS pk,
  JSONExtractString(if(op = 'd', before_data, after_data), 'errormsg') AS errormsg,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'load_judgement'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
