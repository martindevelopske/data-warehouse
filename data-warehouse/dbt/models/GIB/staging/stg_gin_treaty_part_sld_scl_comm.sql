-- source: GIB.tq_gis.gin_treaty_part_sld_scl_comm  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpssc_code') AS tpssc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpssc_tssc_code') AS tpssc_tssc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpssc_trpa_code') AS tpssc_trpa_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpssc_agn_code') AS tpssc_agn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tpssc_agn_sht_desc') AS tpssc_agn_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpssc_comp_rate') AS tpssc_comp_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpssc_comp_amnt') AS tpssc_comp_amnt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_treaty_part_sld_scl_comm'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
