-- source: GIB.tq_gis.gin_camunda_ticket_product  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'tcktp_id') AS tcktp_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tcktp_tckt_code') AS tcktp_tckt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcktp_prod_code') AS tcktp_prod_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_camunda_ticket_product'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
