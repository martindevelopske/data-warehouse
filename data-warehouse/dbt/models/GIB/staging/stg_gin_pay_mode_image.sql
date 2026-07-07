-- source: GIB.tq_gis.gin_pay_mode_image  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'compm_code') AS compm_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'compm_com_code') AS compm_com_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'compm_image') AS compm_image,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_pay_mode_image'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
