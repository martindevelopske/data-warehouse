-- source: GIB.tq_gis.transport_authority_cover_types  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tact_id')   AS tact_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tact_trans_authority') AS tact_trans_authority,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tact_covt_code') AS tact_covt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tact_value') AS tact_value,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'transport_authority_cover_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
