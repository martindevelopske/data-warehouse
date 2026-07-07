-- source: GIB.tq_gis.gin_claim_peril_excesses_temp  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpet_code') AS cpet_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpet_cpt_code') AS cpet_cpt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpet_ssex_code') AS cpet_ssex_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cpet_excess_type') AS cpet_excess_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpet_excess_limit') AS cpet_excess_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpet_excess_rate') AS cpet_excess_rate,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_claim_peril_excesses_temp'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
