-- source: GIB.tq_gis.smformalparameter_s  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'namedobject_id_sequenceid_') AS namedobject_id_sequenceid_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'namedobject_id_objecttype_') AS namedobject_id_objecttype_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'formalparameter_parametername_') AS formalparameter_parametername_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'formalparameter_description_') AS formalparameter_description_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'formalparameter_isscalar_') AS formalparameter_isscalar_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'formalparameter_ismandatory_') AS formalparameter_ismandatory_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'formalparameter_userdefflag_') AS formalparameter_userdefflag_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'numberformalparameter_lbound_') AS numberformalparameter_lbound_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'numberformalparameter_ubound_') AS numberformalparameter_ubound_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'objectformalparameter_fpot_') AS objectformalparameter_fpot_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'smformalparameter_s'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
