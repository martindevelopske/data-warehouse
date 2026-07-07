-- source: GIB.tq_gis.gin_busin_money_a_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bmsa_code') AS bmsa_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bmsa_ipu_code') AS bmsa_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bmsa_item') AS bmsa_item,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bmsa_si')  AS bmsa_si,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bmsa_item_no') AS bmsa_item_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bmsa_qr_code') AS bmsa_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bmsa_qsr_code') AS bmsa_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_busin_money_a_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
