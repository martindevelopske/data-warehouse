-- source: GIB.tq_gis.gin_reins_clm_reserves  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rcr_code')  AS rcr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rcr_trt_code') AS rcr_trt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rcr_trt_sht_desc') AS rcr_trt_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rcr_amt')   AS rcr_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rcr_reserve_dt') AS rcr_reserve_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rcr_cmb_claim_no') AS rcr_cmb_claim_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_reins_clm_reserves'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
