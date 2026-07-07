-- source: GIB.tq_gis.gin_resc_srv_subcl  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rss_code')  AS rss_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rss_rs_code') AS rss_rs_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rss_scl_code') AS rss_scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rss_mandatory') AS rss_mandatory,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rss_remarks') AS rss_remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rss_done_date') AS rss_done_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rss_done_by') AS rss_done_by,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rss_scvts_code') AS rss_scvts_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rss_sect_code') AS rss_sect_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rss_sect_type') AS rss_sect_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rss_apply_as_discount') AS rss_apply_as_discount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rss_charge') AS rss_charge,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_resc_srv_subcl'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
