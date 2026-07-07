-- source: GIB.tq_gis.gin_audit_details  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ad_code')   AS ad_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ad_usr_code') AS ad_usr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ad_aa_code') AS ad_aa_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ad_table_code') AS ad_table_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ad_date_time') AS ad_date_time,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ad_dml_type') AS ad_dml_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ad_what_it_was') AS ad_what_it_was,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ad_what_it_is') AS ad_what_it_is,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ad_prev_data') AS ad_prev_data,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ad_new_data') AS ad_new_data,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ad_table_cols') AS ad_table_cols,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_audit_details'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
