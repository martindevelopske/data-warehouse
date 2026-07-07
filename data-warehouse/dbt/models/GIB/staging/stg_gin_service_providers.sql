-- source: GIB.tq_gis.gin_service_providers  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gsp_code')  AS gsp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gsp_spr_code') AS gsp_spr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gsp_spt_code') AS gsp_spt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gsp_pol_batch_no') AS gsp_pol_batch_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_service_providers'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
