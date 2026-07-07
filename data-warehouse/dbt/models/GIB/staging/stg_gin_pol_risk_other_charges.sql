-- source: GIB.tq_gis.gin_pol_risk_other_charges  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prchg_code') AS prchg_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prchg_pchg_code') AS prchg_pchg_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prchg_ipu_code') AS prchg_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prchg_created_by') AS prchg_created_by,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prchg_amount') AS prchg_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prchg_whtx_amt') AS prchg_whtx_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prchg_net_amount') AS prchg_net_amount,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_pol_risk_other_charges'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
