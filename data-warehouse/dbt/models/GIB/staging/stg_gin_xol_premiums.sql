-- source: GIB.tq_gis.gin_xol_premiums  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xp_code')   AS xp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xp_fiscal_year') AS xp_fiscal_year,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xp_prepared_by') AS xp_prepared_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xp_prepared_date') AS xp_prepared_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xp_authorized') AS xp_authorized,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xp_authorized_date') AS xp_authorized_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xp_authorized_by') AS xp_authorized_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xp_date')  AS xp_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xp_xas_code') AS xp_xas_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xp_payable_amt') AS xp_payable_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xp_amount_paid') AS xp_amount_paid,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xp_os_amt') AS xp_os_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xp_cur_symbol') AS xp_cur_symbol,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xp_cur_code') AS xp_cur_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xp_prem_type') AS xp_prem_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xp_xols_code') AS xp_xols_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xp_mdp_added') AS xp_mdp_added,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xp_claim_no') AS xp_claim_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xp_reinstated') AS xp_reinstated,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_xol_premiums'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
