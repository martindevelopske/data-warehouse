-- source: GIB.tq_gis.gin_company_memo_cc  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cc_code')   AS cc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cc_comem_code') AS cc_comem_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cc_name')  AS cc_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cc_address') AS cc_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cc_remarks') AS cc_remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cc_type')  AS cc_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_company_memo_cc'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
