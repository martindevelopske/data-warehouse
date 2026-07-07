-- source: GIB.tq_gis.gin_bndr_excl_temp_sects03042023  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bets_code') AS bets_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bets_bind_code') AS bets_bind_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bets_covt_code') AS bets_covt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bets_sect_code') AS bets_sect_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bets_excl_tmp_col') AS bets_excl_tmp_col,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bets_scl_code') AS bets_scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bets_zero_limit_allowed') AS bets_zero_limit_allowed,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_bndr_excl_temp_sects03042023'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
