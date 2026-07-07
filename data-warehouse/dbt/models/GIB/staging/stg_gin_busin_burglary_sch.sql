-- source: GIB.tq_gis.gin_busin_burglary_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bbs_code')  AS bbs_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bbs_ipu_code') AS bbs_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbs_item') AS bbs_item,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bbs_declared_si') AS bbs_declared_si,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bbs_first_loss_si') AS bbs_first_loss_si,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bbs_item_no') AS bbs_item_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bbs_qr_code') AS bbs_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bbs_qsr_code') AS bbs_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_busin_burglary_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
