-- source: GIB.tq_gis.gin_web_travel_parties  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wtrvlp_gs_code') AS wtrvlp_gs_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wtrvlp_wtar_name') AS wtrvlp_wtar_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wtrvlp_min_no_of_travellers') AS wtrvlp_min_no_of_travellers,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wtrvlp_max_no_of_travellers') AS wtrvlp_max_no_of_travellers,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_travel_parties'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
