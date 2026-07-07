-- source: GIB.tq_gis.smparalleljob_s  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'namedobject_id_sequenceid_') AS namedobject_id_sequenceid_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'namedobject_id_objecttype_') AS namedobject_id_objecttype_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'paralleljob_isselfdeleting_') AS paralleljob_isselfdeleting_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'paralleljob_lastsavetime_') AS paralleljob_lastsavetime_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'paralleljob_state_') AS paralleljob_state_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'paralleljob_finishstate_') AS paralleljob_finishstate_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'paralleljob_oemjobid_') AS paralleljob_oemjobid_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'smparalleljob_s'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
