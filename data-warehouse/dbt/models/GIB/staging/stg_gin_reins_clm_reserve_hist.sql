-- source: GIB.tq_gis.gin_reins_clm_reserve_hist  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rcrh_code') AS rcrh_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rcrh_trt_code') AS rcrh_trt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rcrh_trt_sht_desc') AS rcrh_trt_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rcrh_amt')  AS rcrh_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rcrh_reserve_dt') AS rcrh_reserve_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rcrh_cmb_claim_no') AS rcrh_cmb_claim_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_reins_clm_reserve_hist'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
