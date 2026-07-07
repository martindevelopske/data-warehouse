-- source: GIB.tq_gis.err_pa_rpt_loading  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'err_pol_batch_no') AS err_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'err_pol_policyno') AS err_pol_policyno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'err_message') AS err_message,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'err_pa_rpt_loading'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
