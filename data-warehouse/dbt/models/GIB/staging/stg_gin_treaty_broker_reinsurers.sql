-- source: GIB.tq_gis.gin_treaty_broker_reinsurers  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trbr_trpa_code') AS trbr_trpa_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trbr_agnt_agent_code') AS trbr_agnt_agent_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trbr_agnt_sht_desc') AS trbr_agnt_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trbr_rei_code') AS trbr_rei_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trbr_uw_year') AS trbr_uw_year,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trbr_comp_rate') AS trbr_comp_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trbr_trs_code') AS trbr_trs_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trbr_trs_sht_desc') AS trbr_trs_sht_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_treaty_broker_reinsurers'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
