-- source: GIB.tq_gis.cfc_address  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cfcpolicy') AS cfcpolicy,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pobox')    AS pobox,
  JSONExtractString(if(op = 'd', before_data, after_data), 'new_pobox') AS new_pobox,
  JSONExtractString(if(op = 'd', before_data, after_data), 'new_boxno') AS new_boxno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'new_postcode') AS new_postcode,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'cfc_address'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
