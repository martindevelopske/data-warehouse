-- source: GIB.tq_gis.gin_currency_dtls  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'curd_code') AS curd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'curd_cur_code') AS curd_cur_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'curd_round_off') AS curd_round_off,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'curd_tolerance_amt') AS curd_tolerance_amt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_currency_dtls'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
