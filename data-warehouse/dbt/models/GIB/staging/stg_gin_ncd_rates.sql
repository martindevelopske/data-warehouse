-- source: GIB.tq_gis.gin_ncd_rates  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ncdr_code') AS ncdr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ncdr_scl_code') AS ncdr_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ncdr_sclcovt_code') AS ncdr_sclcovt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ncdr_covt_code') AS ncdr_covt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ncdr_sect_code') AS ncdr_sect_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ncdr_sect_sht_desc') AS ncdr_sect_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ncdr_lvl')  AS ncdr_lvl,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ncdr_rt_type') AS ncdr_rt_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ncdr_ind_pct') AS ncdr_ind_pct,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ncdr_flr_rngf') AS ncdr_flr_rngf,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ncdr_flr_rngt') AS ncdr_flr_rngt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ncdr_flt_pct') AS ncdr_flt_pct,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ncdr_max_cmpy_vhcl') AS ncdr_max_cmpy_vhcl,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ncdr_max_ind_vhcl') AS ncdr_max_ind_vhcl,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ncdr_loss_ratio_yrs') AS ncdr_loss_ratio_yrs,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_ncd_rates'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
