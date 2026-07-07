-- source: GIB.tq_gis.gin_hotel_excesses_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hex_code')  AS hex_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hex_pol_batch_no') AS hex_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'hex_item') AS hex_item,
  JSONExtractString(if(op = 'd', before_data, after_data), 'hex_excess') AS hex_excess,
  JSONExtractString(if(op = 'd', before_data, after_data), 'hex_item_no') AS hex_item_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_hotel_excesses_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
