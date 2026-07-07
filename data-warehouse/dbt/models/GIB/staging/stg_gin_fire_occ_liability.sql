-- source: GIB.tq_gis.gin_fire_occ_liability  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'fir_occupier') AS fir_occupier,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fir_liability_limit') AS fir_liability_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fir_ipp_code') AS fir_ipp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fir_ipu_code') AS fir_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fir_code')  AS fir_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fir_desc') AS fir_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fir_itemno') AS fir_itemno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fir_qr_code') AS fir_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fir_qsr_code') AS fir_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_fire_occ_liability'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
