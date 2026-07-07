-- source: GIB.tq_gis.evt_profile_events  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'profile_id') AS profile_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'event_id')  AS event_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'event_name') AS event_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'frequency') AS frequency,
  JSONExtractString(if(op = 'd', before_data, after_data), 'frequency_units') AS frequency_units,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'num_args')  AS num_args,
  JSONExtractString(if(op = 'd', before_data, after_data), 'args')     AS args,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fixit_job_id') AS fixit_job_id,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'evt_profile_events'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
