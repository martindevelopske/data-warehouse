-- source: GIB.tq_gis.clms_ri_pcts  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmb_claim_no') AS cmb_claim_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cmb_comp_retention_rate') AS cmb_comp_retention_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trts')      AS trts,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'facre')     AS facre,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tot')       AS tot,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmb_claim_status') AS cmb_claim_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'claims_no_aims') AS claims_no_aims,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ret_per')   AS ret_per,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'kre_per')   AS kre_per,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'quota_per') AS quota_per,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'surplus_per') AS surplus_per,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'facult_per') AS facult_per,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'total_per') AS total_per,
  JSONExtractString(if(op = 'd', before_data, after_data), 'loaded')   AS loaded,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'secsup_per') AS secsup_per,
  JSONExtractString(if(op = 'd', before_data, after_data), 'remarks')  AS remarks,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'clms_ri_pcts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
