-- source: GIB.tq_gis.gin_plate_glass_props  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'pgp_other_business') AS pgp_other_business,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pgp_cause_of_breakages') AS pgp_cause_of_breakages,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pgp_cost_of_repair') AS pgp_cost_of_repair,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pgp_ins_company') AS pgp_ins_company,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pgp_prev_pol_no') AS pgp_prev_pol_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pgp_items_damgd') AS pgp_items_damgd,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pgp_corner_street') AS pgp_corner_street,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pgp_cost_of_design') AS pgp_cost_of_design,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pgp_ipp_code') AS pgp_ipp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pgp_ipu_code') AS pgp_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pgp_fixed_glass') AS pgp_fixed_glass,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pgp_other_fixed_glass') AS pgp_other_fixed_glass,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pgp_diff_addrs') AS pgp_diff_addrs,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_plate_glass_props'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
