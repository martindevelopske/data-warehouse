-- source: GIB.tq_gis.gin_claim_peril_cleanup  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'cp_clm_no') AS cp_clm_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cp_per_type') AS cp_per_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cp_per_peril_type') AS cp_per_peril_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cp_old_per_code') AS cp_old_per_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cp_new_per_code') AS cp_new_per_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cp_old_per_desc') AS cp_old_per_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cp_new_per_desc') AS cp_new_per_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cp_class') AS cp_class,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_claim_peril_cleanup'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
