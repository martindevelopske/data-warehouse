-- source: GIB.tq_gis.gin_trans_date_corrections  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trans_no')  AS trans_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'new_date') AS new_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'old_date') AS old_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policy_no') AS policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'claim_no') AS claim_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'updated')  AS updated,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ggt_date_changed') AS ggt_date_changed,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_trans_date_corrections'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
