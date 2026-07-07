-- source: GIB.tq_gis.clm_police_details_tbl  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'claimnumber') AS claimnumber,
  JSONExtractString(if(op = 'd', before_data, after_data), 'officersname') AS officersname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'officernumber') AS officernumber,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policestationname') AS policestationname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'obnumber') AS obnumber,
  JSONExtractString(if(op = 'd', before_data, after_data), 'obdate')   AS obdate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'abstractnumber') AS abstractnumber,
  JSONExtractString(if(op = 'd', before_data, after_data), 'blameissue') AS blameissue,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tpinsname') AS tpinsname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vehicleregno') AS vehicleregno,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'clm_police_details_tbl'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
