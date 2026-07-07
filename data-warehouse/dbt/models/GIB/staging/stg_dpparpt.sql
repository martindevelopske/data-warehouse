-- source: GIB.tq_gis.dpparpt  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cnt')       AS cnt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prm_amt')   AS prm_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prm_pol_batch_no') AS prm_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prm_pol_policy_no') AS prm_pol_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prm_receipt_no') AS prm_receipt_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'dpparpt'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
