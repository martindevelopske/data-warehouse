-- source: GIB.tq_gis.gin_mail_actions  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'ma_code')  AS ma_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ma_desc')  AS ma_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ma_btr_trans_code') AS ma_btr_trans_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_mail_actions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
