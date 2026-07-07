-- source: GIB.tq_gis.gin_public_liab_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'plsh_code') AS plsh_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'plsh_ipu_code') AS plsh_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'plsh_business') AS plsh_business,
  JSONExtractString(if(op = 'd', before_data, after_data), 'plsh_premises') AS plsh_premises,
  JSONExtractString(if(op = 'd', before_data, after_data), 'plsh_elev_desc') AS plsh_elev_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'plsh_territory') AS plsh_territory,
  JSONExtractString(if(op = 'd', before_data, after_data), 'plsh_any_accident') AS plsh_any_accident,
  JSONExtractString(if(op = 'd', before_data, after_data), 'plsh_any_period') AS plsh_any_period,
  JSONExtractString(if(op = 'd', before_data, after_data), 'plsh_ann_turnover') AS plsh_ann_turnover,
  JSONExtractString(if(op = 'd', before_data, after_data), 'plsh_excess') AS plsh_excess,
  JSONExtractString(if(op = 'd', before_data, after_data), 'plsh_conveyance_mode') AS plsh_conveyance_mode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'plsh_deductible') AS plsh_deductible,
  JSONExtractString(if(op = 'd', before_data, after_data), 'plsh_other_employees') AS plsh_other_employees,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'plsh_est_gross_fees') AS plsh_est_gross_fees,
  JSONExtractString(if(op = 'd', before_data, after_data), 'plsh_partners') AS plsh_partners,
  JSONExtractString(if(op = 'd', before_data, after_data), 'plsh_notes') AS plsh_notes,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'plsh_qr_code') AS plsh_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'plsh_qsr_code') AS plsh_qsr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'plsh_public') AS plsh_public,
  JSONExtractString(if(op = 'd', before_data, after_data), 'plsh_any_liability') AS plsh_any_liability,
  JSONExtractString(if(op = 'd', before_data, after_data), 'plsh_ann_premium_cover') AS plsh_ann_premium_cover,
  JSONExtractString(if(op = 'd', before_data, after_data), 'plsh_any_person') AS plsh_any_person,
  JSONExtractString(if(op = 'd', before_data, after_data), 'plsh_any_event') AS plsh_any_event,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_public_liab_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
