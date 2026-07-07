-- source: GIB.tq_gis.smschedule_s  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'namedobject_id_sequenceid_') AS namedobject_id_sequenceid_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'namedobject_id_objecttype_') AS namedobject_id_objecttype_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'schedule_hasexpiration_') AS schedule_hasexpiration_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'schedule_exp_date_') AS schedule_exp_date_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'schedule_exp_tod_spm_') AS schedule_exp_tod_spm_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'schedule_exp_tod_zone_') AS schedule_exp_tod_zone_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'repeated_isimmediate_') AS repeated_isimmediate_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'repeated_starttime_date_') AS repeated_starttime_date_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'repeated_starttime_tod_spm_') AS repeated_starttime_tod_spm_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'repeated_starttime_tod_zone_') AS repeated_starttime_tod_zone_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'repeated_secondsinperiod_') AS repeated_secondsinperiod_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'smschedule_s'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
