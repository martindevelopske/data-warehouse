-- source: GIB.tq_gis.gin_pol_misc_coin_fees  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pmcf_code') AS pmcf_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pmcf_pofe_code') AS pmcf_pofe_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pmcf_agnt_agent_code') AS pmcf_agnt_agent_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pmcf_agnt_sht_desc') AS pmcf_agnt_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pmcf_perct') AS pmcf_perct,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pmcf_amount') AS pmcf_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pmcf_payable') AS pmcf_payable,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_pol_misc_coin_fees'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
