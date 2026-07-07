-- source: GIB.tq_gis.gin_holiday_travel_sch  topic: GIB_tq_gis_low
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hts_code')  AS hts_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hts_ipu_code') AS hts_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'hts_sections') AS hts_sections,
  JSONExtractString(if(op = 'd', before_data, after_data), 'hts_si')   AS hts_si,
  JSONExtractString(if(op = 'd', before_data, after_data), 'hts_prem') AS hts_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hts_qsr_code') AS hts_qsr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hts_qr_code') AS hts_qr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'hts_destination') AS hts_destination,
  JSONExtractString(if(op = 'd', before_data, after_data), 'hts_excess') AS hts_excess,
  JSONExtractString(if(op = 'd', before_data, after_data), 'hts_emb_code') AS hts_emb_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_low
WHERE source_table = 'gin_holiday_travel_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
