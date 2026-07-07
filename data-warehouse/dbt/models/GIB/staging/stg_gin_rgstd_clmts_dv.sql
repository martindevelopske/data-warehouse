-- source: GIB.tq_gis.gin_rgstd_clmts_dv  topic: GIB_tq_gis_low
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rgcld_code') AS rgcld_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rgcld_div_no') AS rgcld_div_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rgcld_div_status') AS rgcld_div_status,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rcld_clmt_code') AS rcld_clmt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rgcld_dtt_code') AS rgcld_dtt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rgcld_inv_no') AS rgcld_inv_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rgcld_rec_dt') AS rgcld_rec_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rgcld_date') AS rgcld_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rgcld_exgratia') AS rgcld_exgratia,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_low
WHERE source_table = 'gin_rgstd_clmts_dv'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
