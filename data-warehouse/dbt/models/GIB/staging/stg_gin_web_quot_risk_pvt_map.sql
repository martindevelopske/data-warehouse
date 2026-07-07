-- source: GIB.tq_gis.gin_web_quot_risk_pvt_map  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'code')      AS code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pvt_qrl_code') AS pvt_qrl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pvt_qr_code') AS pvt_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pri_qr_code') AS pri_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'quot_code') AS quot_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sect_code') AS sect_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bind_code') AS bind_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'covt_code') AS covt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pri_ipu_code') AS pri_ipu_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_quot_risk_pvt_map'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
