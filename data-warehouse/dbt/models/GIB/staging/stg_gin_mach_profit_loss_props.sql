-- source: GIB.tq_gis.gin_mach_profit_loss_props  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpl_code')  AS mpl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpl_man_yr') AS mpl_man_yr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpl_indem_period') AS mpl_indem_period,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpl_importance') AS mpl_importance,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpl_spare_avail') AS mpl_spare_avail,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpl_ipp_code') AS mpl_ipp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpl_ipu_code') AS mpl_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpl_works') AS mpl_works,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpl_fire_ins') AS mpl_fire_ins,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpl_conloss_ins') AS mpl_conloss_ins,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpl_mach_ins') AS mpl_mach_ins,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpl_mach_pol_doc') AS mpl_mach_pol_doc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpl_prev_ins') AS mpl_prev_ins,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpl_prev_ins_co') AS mpl_prev_ins_co,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpl_auditor') AS mpl_auditor,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpl_firm_estab') AS mpl_firm_estab,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpl_works_exist') AS mpl_works_exist,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpl_product_mthd') AS mpl_product_mthd,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpl_nof_interupt') AS mpl_nof_interupt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpl_interupt_dur') AS mpl_interupt_dur,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpl_production_desc') AS mpl_production_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpl_repair_wrk') AS mpl_repair_wrk,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpl_ext_repair_wrk') AS mpl_ext_repair_wrk,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpl_maintain') AS mpl_maintain,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpl_nof_emp') AS mpl_nof_emp,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpl_nof_maint_emp') AS mpl_nof_maint_emp,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpl_fluctuation') AS mpl_fluctuation,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_mach_profit_loss_props'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
