-- source: GIB.tq_gis.gin_edp_losses  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'edpl_code') AS edpl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'edpl_manf') AS edpl_manf,
  JSONExtractString(if(op = 'd', before_data, after_data), 'edpl_type') AS edpl_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'edpl_manf_yr') AS edpl_manf_yr,
  JSONExtractString(if(op = 'd', before_data, after_data), 'edpl_owner') AS edpl_owner,
  JSONExtractString(if(op = 'd', before_data, after_data), 'edpl_lease_liab') AS edpl_lease_liab,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'edpl_daily_whrs') AS edpl_daily_whrs,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'edpl_bakup_hrs') AS edpl_bakup_hrs,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'edpl_bakup_cost') AS edpl_bakup_cost,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'edpl_bakup_dys') AS edpl_bakup_dys,
  JSONExtractString(if(op = 'd', before_data, after_data), 'edpl_ups') AS edpl_ups,
  JSONExtractString(if(op = 'd', before_data, after_data), 'edpl_ups_val_incl') AS edpl_ups_val_incl,
  JSONExtractString(if(op = 'd', before_data, after_data), 'edpl_air_con') AS edpl_air_con,
  JSONExtractString(if(op = 'd', before_data, after_data), 'edpl_alt_sys') AS edpl_alt_sys,
  JSONExtractString(if(op = 'd', before_data, after_data), 'edpl_out_sys') AS edpl_out_sys,
  JSONExtractString(if(op = 'd', before_data, after_data), 'edpl_out_own') AS edpl_out_own,
  JSONExtractString(if(op = 'd', before_data, after_data), 'edpl_own_addr') AS edpl_own_addr,
  JSONExtractString(if(op = 'd', before_data, after_data), 'edpl_spcond') AS edpl_spcond,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'edpl_usg_freq') AS edpl_usg_freq,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'edpl_max_dur') AS edpl_max_dur,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'edpl_max_cost') AS edpl_max_cost,
  JSONExtractString(if(op = 'd', before_data, after_data), 'edpl_cmb_claim_no') AS edpl_cmb_claim_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_edp_losses'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
