-- source: GIB.tq_gis.gin_agent_cert_scrn_order  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agco_agn_code') AS agco_agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agco_number') AS agco_number,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_agent_cert_scrn_order'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
