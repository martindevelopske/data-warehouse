-- source: GIB.tq_gis.new_claim_numbers  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'old_claim_no') AS old_claim_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'current_claim_no') AS current_claim_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'new_claimno') AS new_claimno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'renamed')  AS renamed,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'new_claim_numbers'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
