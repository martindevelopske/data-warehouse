-- source: GIB.tq_gis.gin_trip_policy_sec2  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gtpsb_code') AS gtpsb_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gtpsb_ipu_code') AS gtpsb_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gtpsb_sgl_article_lmt') AS gtpsb_sgl_article_lmt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gtpsb_tot_limit') AS gtpsb_tot_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gtpsb_qr_code') AS gtpsb_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gtpsb_qsr_code') AS gtpsb_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_trip_policy_sec2'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
