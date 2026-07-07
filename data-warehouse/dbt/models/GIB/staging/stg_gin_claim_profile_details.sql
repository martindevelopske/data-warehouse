-- source: GIB.tq_gis.gin_claim_profile_details  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cprofd_row_num') AS cprofd_row_num,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cprofd_cprofm_code') AS cprofd_cprofm_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cprofd_range_from') AS cprofd_range_from,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cprofd_range_to') AS cprofd_range_to,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cprofd_claim_reserve') AS cprofd_claim_reserve,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cprofd_no_of_claims') AS cprofd_no_of_claims,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cprofd_outstanding_reserve') AS cprofd_outstanding_reserve,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cprofd_fstsup') AS cprofd_fstsup,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cprofd_secsup') AS cprofd_secsup,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cprofd_facre') AS cprofd_facre,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cprofd_qouta_share') AS cprofd_qouta_share,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cprofd_mand_share') AS cprofd_mand_share,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_claim_profile_details'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
