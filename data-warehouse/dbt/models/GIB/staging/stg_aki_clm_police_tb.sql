-- source: GIB.tq_gis.aki_clm_police_tb  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'investigator') AS investigator,
  JSONExtractString(if(op = 'd', before_data, after_data), 'investigator_no') AS investigator_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'police_addr') AS police_addr,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ob_number') AS ob_number,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ob_date')  AS ob_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'intended_prosecution') AS intended_prosecution,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'aki_clm_police_tb'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
