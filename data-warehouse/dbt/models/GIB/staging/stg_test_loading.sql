-- source: GIB.tq_gis.test_loading  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'fsch_property_insured') AS fsch_property_insured,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fsch_amt')  AS fsch_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fsch_item_no') AS fsch_item_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'test_loading'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
