-- source: GIB.tq_gis.smrelease_s  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'namedobject_id_sequenceid_') AS namedobject_id_sequenceid_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'namedobject_id_objecttype_') AS namedobject_id_objecttype_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'release_state_') AS release_state_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'release_mediatype_') AS release_mediatype_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'release_prodfiletype_') AS release_prodfiletype_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'release_location_') AS release_location_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'release_description_') AS release_description_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'release_partnumber_') AS release_partnumber_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'release_thirdpartyreleasepram_') AS release_thirdpartyreleasepram_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'release_userremark_') AS release_userremark_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'smrelease_s'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
