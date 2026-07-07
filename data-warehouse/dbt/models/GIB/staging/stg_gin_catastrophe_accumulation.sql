-- source: GIB.tq_gis.gin_catastrophe_accumulation  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'catacc_code') AS catacc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'catacc_cmb_claim_no') AS catacc_cmb_claim_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'catacc_cat_code') AS catacc_cat_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'catacc_date') AS catacc_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'catacc_amount') AS catacc_amount,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_catastrophe_accumulation'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
