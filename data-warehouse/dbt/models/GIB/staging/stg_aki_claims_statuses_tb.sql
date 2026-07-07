-- source: GIB.tq_gis.aki_claims_statuses_tb  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'claim_no') AS claim_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'declined') AS declined,
  JSONExtractString(if(op = 'd', before_data, after_data), 'reasons_rejected') AS reasons_rejected,
  JSONExtractString(if(op = 'd', before_data, after_data), 'status')   AS status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'causation') AS causation,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ex_gratia') AS ex_gratia,
  JSONExtractString(if(op = 'd', before_data, after_data), 'exg_reason') AS exg_reason,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'aki_claims_statuses_tb'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
