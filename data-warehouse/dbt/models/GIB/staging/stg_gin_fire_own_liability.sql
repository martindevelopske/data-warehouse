-- source: GIB.tq_gis.gin_fire_own_liability  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'fol_owner') AS fol_owner,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fol_liability_limit') AS fol_liability_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fol_ipp_code') AS fol_ipp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fol_ipu_code') AS fol_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fol_code')  AS fol_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fol_desc') AS fol_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fol_itemno') AS fol_itemno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fol_qr_code') AS fol_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fol_qsr_code') AS fol_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_fire_own_liability'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
