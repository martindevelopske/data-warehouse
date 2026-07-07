-- source: GIB.tq_gis.gin_clm_perils_temp  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpt_code')  AS cpt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpt_peril_code') AS cpt_peril_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpt_peril_amt') AS cpt_peril_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpt_grp_code') AS cpt_grp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpt_clmp_code') AS cpt_clmp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cpt_peril_level') AS cpt_peril_level,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cpt_peril') AS cpt_peril,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpt_peril_estmate') AS cpt_peril_estmate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cpt_third_party') AS cpt_third_party,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpt_cld_code') AS cpt_cld_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cpt_div_no') AS cpt_div_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpt_excess_amt') AS cpt_excess_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cpt_excess_allowed') AS cpt_excess_allowed,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpt_rein_amt') AS cpt_rein_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpt_salvage_amt') AS cpt_salvage_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cpt_communication_mode') AS cpt_communication_mode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cpt_payment_mode') AS cpt_payment_mode,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpt_prp_code') AS cpt_prp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpt_main_peril_code') AS cpt_main_peril_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpt_peril_rate') AS cpt_peril_rate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cpt_liability_addmission') AS cpt_liability_addmission,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cpt_liab_addm_date') AS cpt_liab_addm_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cpt_liab_condition') AS cpt_liab_condition,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cpt_recovered') AS cpt_recovered,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cpt_recover_date') AS cpt_recover_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cpt_condition') AS cpt_condition,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cpt_user') AS cpt_user,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_clm_perils_temp'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
