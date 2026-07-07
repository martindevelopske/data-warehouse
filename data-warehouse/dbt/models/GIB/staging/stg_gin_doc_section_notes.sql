-- source: GIB.tq_gis.gin_doc_section_notes  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dsecn_code') AS dsecn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dsecn_note') AS dsecn_note,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dsecn_dssec_code') AS dsecn_dssec_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dsecn_scl_code') AS dsecn_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dsecn_level') AS dsecn_level,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_doc_section_notes'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
