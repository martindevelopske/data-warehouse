-- source: GIB.tq_gis.gin_books_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bsc_code')  AS bsc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bsc_ipu_code') AS bsc_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bsc_item_no') AS bsc_item_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bsc_sht_desc') AS bsc_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bsc_desc') AS bsc_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bsc_si_amt') AS bsc_si_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bsc_qr_code') AS bsc_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bsc_qsr_code') AS bsc_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_books_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
