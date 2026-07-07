-- source: GIB.tq_gis.gin_court_advocates_190424  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gca_code')  AS gca_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gca_gcc_code') AS gca_gcc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gca_apco_code') AS gca_apco_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gca_wef_date') AS gca_wef_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gca_wet_date') AS gca_wet_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gca_email') AS gca_email,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gca_mobile') AS gca_mobile,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gca_address') AS gca_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gca_postal_code') AS gca_postal_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_court_advocates_190424'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
