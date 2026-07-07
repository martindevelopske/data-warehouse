-- source: GIB.tq_gis.gin_public_liab_other_dtls  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'plsho_code') AS plsho_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'plsho_veh_used') AS plsho_veh_used,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'plsho_qr_code') AS plsho_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'plsho_qsr_code') AS plsho_qsr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'plsho_ipu_code') AS plsho_ipu_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_public_liab_other_dtls'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
