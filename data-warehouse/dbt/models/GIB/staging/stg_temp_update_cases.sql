-- source: GIB.tq_gis.temp_update_cases  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'claim_no') AS claim_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'booked_date') AS booked_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'loss_date') AS loss_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'court_name') AS court_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'case_no')  AS case_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'nature_of_claim') AS nature_of_claim,
  JSONExtractString(if(op = 'd', before_data, after_data), 'third_party_advocates') AS third_party_advocates,
  JSONExtractString(if(op = 'd', before_data, after_data), 'geminia_advocates') AS geminia_advocates,
  JSONExtractString(if(op = 'd', before_data, after_data), 'case_status') AS case_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'person_updating') AS person_updating,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'temp_update_cases'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
