-- source: GIB.tq_gis.gin_busin_public_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bps_code')  AS bps_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bps_ipu_code') AS bps_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bps_item') AS bps_item,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bps_si')   AS bps_si,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bps_item_no') AS bps_item_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bps_qr_code') AS bps_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bps_qsr_code') AS bps_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_busin_public_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
