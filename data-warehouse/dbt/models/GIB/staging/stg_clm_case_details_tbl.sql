-- source: GIB.tq_gis.clm_case_details_tbl  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'claimnumber') AS claimnumber,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policynumber') AS policynumber,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vehiclereg') AS vehiclereg,
  JSONExtractString(if(op = 'd', before_data, after_data), 'courtname') AS courtname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'town')     AS town,
  JSONExtractString(if(op = 'd', before_data, after_data), 'casenumber') AS casenumber,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'amountawarded') AS amountawarded,
  JSONExtractString(if(op = 'd', before_data, after_data), 'awarddate') AS awarddate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'amountpaid') AS amountpaid,
  JSONExtractString(if(op = 'd', before_data, after_data), 'appeal')   AS appeal,
  JSONExtractString(if(op = 'd', before_data, after_data), 'auctioneername') AS auctioneername,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'clm_case_details_tbl'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
