-- source: GIB.tq_gis.gin_dppa_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dppas_code') AS dppas_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dppas_ipu_code') AS dppas_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dppas_death_amt') AS dppas_death_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dppas_pd_amt') AS dppas_pd_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dppas_ttd_amt') AS dppas_ttd_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dppas_me_amt') AS dppas_me_amt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_dppa_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
