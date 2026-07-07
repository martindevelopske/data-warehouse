-- source: GIB.tq_gis.clms_claimants_perils  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmb_claim_no') AS cmb_claim_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clmt_code') AS clmt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clmp_code') AS clmp_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'clms_claimants_perils'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
