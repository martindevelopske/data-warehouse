-- source: GIB.tq_gis.gin_motor_sch_cover_extensions  topic: GIB_tq_gis_high
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mce_code')  AS mce_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mce_ipu_code') AS mce_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mce_itemno') AS mce_itemno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mce_description') AS mce_description,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mce_limit') AS mce_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mce_qsr_code') AS mce_qsr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mce_qr_code') AS mce_qr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_high
WHERE source_table = 'gin_motor_sch_cover_extensions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
