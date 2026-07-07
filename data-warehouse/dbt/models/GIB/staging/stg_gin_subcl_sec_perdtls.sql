-- source: GIB.tq_gis.gin_subcl_sec_perdtls  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sspd_code') AS sspd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sspd_ssp_code') AS sspd_ssp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sspd_loss_type') AS sspd_loss_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sspd_excess_type') AS sspd_excess_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sspd_excess') AS sspd_excess,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sspd_excess_min') AS sspd_excess_min,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sspd_excess_max') AS sspd_excess_max,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sspd_claim_excess_type') AS sspd_claim_excess_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sspd_claim_excess') AS sspd_claim_excess,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sspd_claim_excess_min') AS sspd_claim_excess_min,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sspd_claim_excess_max') AS sspd_claim_excess_max,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_subcl_sec_perdtls'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
