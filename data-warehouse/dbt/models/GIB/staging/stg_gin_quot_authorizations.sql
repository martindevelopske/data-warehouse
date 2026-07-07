-- source: GIB.tq_gis.gin_quot_authorizations  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gqa_code')  AS gqa_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gqa_spsal_code') AS gqa_spsal_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gqa_sprsa_code') AS gqa_sprsa_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gqa_level') AS gqa_level,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gqa_tot_levels') AS gqa_tot_levels,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gqa_authorized') AS gqa_authorized,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gqa_authorized_date') AS gqa_authorized_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gqa_authorized_usr_code') AS gqa_authorized_usr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gqa_quot_code') AS gqa_quot_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_quot_authorizations'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
