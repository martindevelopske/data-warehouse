-- source: GIB.tq_gis.gin_policy_elecdoc_status  topic: GIB_tq_gis_medium
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpes_code') AS gpes_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpes_pol_batch_no') AS gpes_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpes_dispatch_appl') AS gpes_dispatch_appl,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpes_prepared_by') AS gpes_prepared_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpes_prepared_date') AS gpes_prepared_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpes_docexcemp_reason') AS gpes_docexcemp_reason,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_medium
WHERE source_table = 'gin_policy_elecdoc_status'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
