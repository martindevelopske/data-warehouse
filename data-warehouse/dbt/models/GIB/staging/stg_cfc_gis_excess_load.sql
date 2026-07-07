-- source: GIB.tq_gis.cfc_gis_excess_load  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'prm_pol_policy_no') AS prm_pol_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prm_receipt_no') AS prm_receipt_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prm_receipt_date') AS prm_receipt_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prm_amt')   AS prm_amt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'cfc_gis_excess_load'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
