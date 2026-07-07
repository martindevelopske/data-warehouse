-- source: GIB.tq_gis.gin_ibnr_transactions  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'uirans_code') AS uirans_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'uirans_year') AS uirans_year,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'uirans_month') AS uirans_month,
  JSONExtractString(if(op = 'd', before_data, after_data), 'uirans_prepared_by') AS uirans_prepared_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'uirans_prepared_date') AS uirans_prepared_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'uirans_authorized_date') AS uirans_authorized_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'uirans_authorized_by') AS uirans_authorized_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'uirans_authorized') AS uirans_authorized,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_ibnr_transactions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
