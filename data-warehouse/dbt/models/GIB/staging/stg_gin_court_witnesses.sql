-- source: GIB.tq_gis.gin_court_witnesses  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ccw_code')  AS ccw_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ccw_id_no') AS ccw_id_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ccw_address') AS ccw_address,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ccw_tel')   AS ccw_tel,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ccw_mobile_no') AS ccw_mobile_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ccw_email') AS ccw_email,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ccw_cwt_code') AS ccw_cwt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ccw_zip')  AS ccw_zip,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ccw_town') AS ccw_town,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ccw_name') AS ccw_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_court_witnesses'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
