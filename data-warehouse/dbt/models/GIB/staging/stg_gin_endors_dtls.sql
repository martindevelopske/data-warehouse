-- source: GIB.tq_gis.gin_endors_dtls  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'edt_code')  AS edt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'edt_pol_batch_no') AS edt_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'edt_pol_policy_no') AS edt_pol_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'edt_item') AS edt_item,
  JSONExtractString(if(op = 'd', before_data, after_data), 'edt_desc') AS edt_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'edt_desc1') AS edt_desc1,
  JSONExtractString(if(op = 'd', before_data, after_data), 'edt_desc2') AS edt_desc2,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'edt_limit_amt') AS edt_limit_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'edt_item_no') AS edt_item_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_endors_dtls'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
