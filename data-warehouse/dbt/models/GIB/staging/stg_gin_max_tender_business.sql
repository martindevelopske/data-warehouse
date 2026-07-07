-- source: GIB.tq_gis.gin_max_tender_business  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtb_code')  AS mtb_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtb_percentage') AS mtb_percentage,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtb_amount') AS mtb_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtb_brn_code') AS mtb_brn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtb_gby_code') AS mtb_gby_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mtb_tran_type') AS mtb_tran_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtb_qsc_code') AS mtb_qsc_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_max_tender_business'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
