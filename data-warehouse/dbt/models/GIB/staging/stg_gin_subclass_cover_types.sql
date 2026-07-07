-- source: GIB.tq_gis.gin_subclass_cover_types  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sclcovt_code') AS sclcovt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sclcovt_covt_code') AS sclcovt_covt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sclcovt_covt_sht_desc') AS sclcovt_covt_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sclcovt_scl_code') AS sclcovt_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sclcovt_ct_code') AS sclcovt_ct_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sclcovt_ct_sht_desc') AS sclcovt_ct_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sclcovt_min_prem') AS sclcovt_min_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sclcovt_endos_min_prem') AS sclcovt_endos_min_prem,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sclcovt_desc') AS sclcovt_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sclcovt_default') AS sclcovt_default,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sclcovt_dlt_si_cur_code') AS sclcovt_dlt_si_cur_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sclcovt_dlt_si_exc_rate') AS sclcovt_dlt_si_exc_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sclcovt_default_si') AS sclcovt_default_si,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sclcovt_install_type') AS sclcovt_install_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sclcovt_max_installs') AS sclcovt_max_installs,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sclcovt_pymt_install_pcts') AS sclcovt_pymt_install_pcts,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sclcovt_install_periods') AS sclcovt_install_periods,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sclcovt_minimum_prem') AS sclcovt_minimum_prem,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sclcovt_surv_val_req') AS sclcovt_surv_val_req,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sclcovt_web_show') AS sclcovt_web_show,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sclcovt_val_limit_amt') AS sclcovt_val_limit_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sclcovt_organization_code') AS sclcovt_organization_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_subclass_cover_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
