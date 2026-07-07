-- source: GIB.tq_gis.gin_load_pa_toleranc_multiple  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'no_of_rcpt_rvd') AS no_of_rcpt_rvd,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pol_batch_no') AS pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_policy_no') AS pol_policy_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rcpt_amt')  AS rcpt_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'uwyr')      AS uwyr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'expected_amt') AS expected_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'diff')      AS diff,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tolerance') AS tolerance,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_load_pa_toleranc_multiple'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
