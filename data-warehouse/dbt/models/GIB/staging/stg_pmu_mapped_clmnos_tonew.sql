-- source: GIB.tq_gis.pmu_mapped_clmnos_tonew  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmb_claim_no') AS cmb_claim_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmb_old_claim_no') AS cmb_old_claim_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'pmu_mapped_clmnos_tonew'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
