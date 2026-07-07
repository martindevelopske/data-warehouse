-- source: GIB.tq_gis.smmonthweekentry_s  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'namedobject_id_sequenceid_') AS namedobject_id_sequenceid_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'namedobject_id_objecttype_') AS namedobject_id_objecttype_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'monthweekentry_day_wkofmon_') AS monthweekentry_day_wkofmon_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'monthweekentry_day_dofwk_') AS monthweekentry_day_dofwk_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'monthweekentry_tofday_spm_') AS monthweekentry_tofday_spm_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'monthweekentry_tofday_zone_') AS monthweekentry_tofday_zone_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'smmonthweekentry_s'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
