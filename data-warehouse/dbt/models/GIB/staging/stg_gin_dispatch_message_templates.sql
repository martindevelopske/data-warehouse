-- source: GIB.tq_gis.gin_dispatch_message_templates  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dmt_code')  AS dmt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dmt_msgt_code') AS dmt_msgt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dmt_dd_code') AS dmt_dd_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dmt_client_type') AS dmt_client_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dmt_trans_type') AS dmt_trans_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_dispatch_message_templates'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
