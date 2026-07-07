-- source: GIB.tq_gis.gin_money_sections  topic: GIB_tq_gis_medium
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'gms_section') AS gms_section,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gms_section_desc') AS gms_section_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gms_value') AS gms_value,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gms_ipu_code') AS gms_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gms_itemno') AS gms_itemno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gms_qr_code') AS gms_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gms_qsr_code') AS gms_qsr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gms_limit_liability') AS gms_limit_liability,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gms_location') AS gms_location,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gms_code')  AS gms_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsm_sum_insured') AS gsm_sum_insured,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_medium
WHERE source_table = 'gin_money_sections'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
