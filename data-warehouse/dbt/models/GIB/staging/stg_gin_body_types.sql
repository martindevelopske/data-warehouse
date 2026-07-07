-- source: GIB.tq_gis.gin_body_types  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mobd_code') AS mobd_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mobd_sht_desc') AS mobd_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mobd_desc') AS mobd_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mobd_naicom_bd_type') AS mobd_naicom_bd_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_body_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
