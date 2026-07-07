-- source: GIB.tq_gis.gin_dischrge_voucher_status  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dvs_code')  AS dvs_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dvs_status') AS dvs_status,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_dischrge_voucher_status'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
