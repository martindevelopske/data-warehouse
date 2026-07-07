-- source: GIB.tq_gis.gin_renewal_print  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grp_pol_batch_no') AS grp_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grp_user') AS grp_user,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grp_user_code') AS grp_user_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grp_code')  AS grp_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_renewal_print'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
