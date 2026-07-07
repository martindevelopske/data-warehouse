-- source: GIB.tq_gis.gin_marine_cargos_lv2  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'maca_code') AS maca_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'maca_ipu_code') AS maca_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'maca_despatch_dt') AS maca_despatch_dt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'maca_bol_no') AS maca_bol_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'maca_caf_agent') AS maca_caf_agent,
  JSONExtractString(if(op = 'd', before_data, after_data), 'maca_consg_addr') AS maca_consg_addr,
  JSONExtractString(if(op = 'd', before_data, after_data), 'maca_container') AS maca_container,
  JSONExtractString(if(op = 'd', before_data, after_data), 'maca_hse_to_hse') AS maca_hse_to_hse,
  JSONExtractString(if(op = 'd', before_data, after_data), 'maca_nof_containers') AS maca_nof_containers,
  JSONExtractString(if(op = 'd', before_data, after_data), 'maca_srcc_cov') AS maca_srcc_cov,
  JSONExtractString(if(op = 'd', before_data, after_data), 'maca_declare_dt') AS maca_declare_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'maca_single_sending') AS maca_single_sending,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_marine_cargos_lv2'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
