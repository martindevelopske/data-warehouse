-- source: GIB.tq_gis.gin_frst_loss_dtls  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fst_code')  AS fst_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fst_amnt')  AS fst_amnt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fst_ipu_code') AS fst_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fst_qr_code') AS fst_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fst_qsr_code') AS fst_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_frst_loss_dtls'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
