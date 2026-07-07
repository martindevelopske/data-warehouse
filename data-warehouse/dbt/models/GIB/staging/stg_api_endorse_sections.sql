-- source: GIB.tq_gis.api_endorse_sections  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'endsec_code') AS endsec_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'endsec_endi_id') AS endsec_endi_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'endsec_pil_code') AS endsec_pil_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'endsec_limit_amt') AS endsec_limit_amt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'api_endorse_sections'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
