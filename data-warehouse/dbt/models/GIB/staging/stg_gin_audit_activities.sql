-- source: GIB.tq_gis.gin_audit_activities  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'aa_code')   AS aa_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aa_table_name') AS aa_table_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aa_store_flag') AS aa_store_flag,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aa_store_what_it_was') AS aa_store_what_it_was,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aa_store_what_it_is') AS aa_store_what_it_is,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'aa_table_code') AS aa_table_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_audit_activities'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
