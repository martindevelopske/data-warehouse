-- source: GIB.tq_gis.claims_perils_cleaning  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'claim_no') AS claim_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'os_before') AS os_before,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'os_after')  AS os_after,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clm_status') AS clm_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cleaned')  AS cleaned,
  JSONExtractString(if(op = 'd', before_data, after_data), 'remarks')  AS remarks,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clm_dateno') AS clm_dateno,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'claims_perils_cleaning'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
