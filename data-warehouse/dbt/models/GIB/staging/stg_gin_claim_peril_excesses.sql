-- source: GIB.tq_gis.gin_claim_peril_excesses  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpe_code')  AS cpe_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpe_clmp_code') AS cpe_clmp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpe_ssex_code') AS cpe_ssex_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cpe_excess_type') AS cpe_excess_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpe_excess_limit') AS cpe_excess_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpe_excess_rate') AS cpe_excess_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpe_excess_amt') AS cpe_excess_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpe_claim_excess') AS cpe_claim_excess,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpe_excess_change_amt') AS cpe_excess_change_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpe_claim_excess_change_amt') AS cpe_claim_excess_change_amt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_claim_peril_excesses'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
