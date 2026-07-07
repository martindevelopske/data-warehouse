-- source: GIB.tq_gis.smweeklyentry_s  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'namedobject_id_sequenceid_') AS namedobject_id_sequenceid_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'namedobject_id_objecttype_') AS namedobject_id_objecttype_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'weeklyentry_day_') AS weeklyentry_day_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'weeklyentry_tofday_spm_') AS weeklyentry_tofday_spm_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'weeklyentry_tofday_zone_') AS weeklyentry_tofday_zone_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'smweeklyentry_s'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
