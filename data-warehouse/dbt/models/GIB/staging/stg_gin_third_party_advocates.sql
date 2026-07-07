-- source: GIB.tq_gis.gin_third_party_advocates  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpa_code')  AS tpa_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpa_gcc_code') AS tpa_gcc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpa_spr_code') AS tpa_spr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpa_tpi_code') AS tpa_tpi_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_third_party_advocates'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
