-- source: GIB.tq_gis.gin_policy_coagencies  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'coagn_code') AS coagn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'coagn_agn_code') AS coagn_agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'coagn_pct') AS coagn_pct,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'coagn_pol_batch_no') AS coagn_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'coagn_comm_amt') AS coagn_comm_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'coagn_prem_amt') AS coagn_prem_amt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_policy_coagencies'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
