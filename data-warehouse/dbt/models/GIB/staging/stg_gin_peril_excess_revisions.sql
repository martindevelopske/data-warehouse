-- source: GIB.tq_gis.gin_peril_excess_revisions  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pexr_code') AS pexr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pexr_per_pt_code') AS pexr_per_pt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pexr_type') AS pexr_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pexr_excess_amount') AS pexr_excess_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pexr_ggt_trans_no') AS pexr_ggt_trans_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pexr_btr_trans_code') AS pexr_btr_trans_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pexr_perrev_code') AS pexr_perrev_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pexr_clmp_code') AS pexr_clmp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pexr_claim_excess_amt') AS pexr_claim_excess_amt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_peril_excess_revisions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
