-- source: GIB.tq_gis.gin_policy_end_remarks  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'polrmk_code') AS polrmk_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'polrmk_pol_batch_no') AS polrmk_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'polrmk_remarks') AS polrmk_remarks,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_policy_end_remarks'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
