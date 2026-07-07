-- source: GIB.tq_gis.gin_public_liab_sch_p  topic: GIB_tq_gis_low
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'plfp_code') AS plfp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'plfp_item_no') AS plfp_item_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'plfp_item_desc') AS plfp_item_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'plfp_limit') AS plfp_limit,
  JSONExtractString(if(op = 'd', before_data, after_data), 'plfp_premises') AS plfp_premises,
  JSONExtractString(if(op = 'd', before_data, after_data), 'plfp_public') AS plfp_public,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'plfp_ipu_code') AS plfp_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'plfp_qr_code') AS plfp_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'plfp_qsr_code') AS plfp_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_low
WHERE source_table = 'gin_public_liab_sch_p'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
