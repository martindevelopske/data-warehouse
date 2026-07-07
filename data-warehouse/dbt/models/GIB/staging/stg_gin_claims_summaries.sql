-- source: GIB.tq_gis.gin_claims_summaries  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cms_scl_code') AS cms_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cms_pro_code') AS cms_pro_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cms_uwyr')  AS cms_uwyr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cms_month') AS cms_month,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cms_ost_bf') AS cms_ost_bf,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cms_new_reserve') AS cms_new_reserve,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cms_revisions') AS cms_revisions,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cms_claim_paid') AS cms_claim_paid,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cms_fee_paid') AS cms_fee_paid,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cms_recovery') AS cms_recovery,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cms_salvage') AS cms_salvage,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cms_ost_cf') AS cms_ost_cf,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_claims_summaries'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
