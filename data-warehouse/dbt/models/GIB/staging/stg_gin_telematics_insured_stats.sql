-- source: GIB.tq_gis.gin_telematics_insured_stats  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tis_code')  AS tis_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tis_policy_no') AS tis_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tis_driving_time') AS tis_driving_time,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tis_driving_distance') AS tis_driving_distance,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tis_max_speed') AS tis_max_speed,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tis_no_of_exceptions') AS tis_no_of_exceptions,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tis_score') AS tis_score,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tis_filter_begin') AS tis_filter_begin,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tis_filter_end') AS tis_filter_end,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tis_min_score') AS tis_min_score,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tis_max_score') AS tis_max_score,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tis_retrieval_dt') AS tis_retrieval_dt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_telematics_insured_stats'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
