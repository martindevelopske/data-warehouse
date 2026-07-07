-- source: GIB.tq_gis.hpe_personnel_leave_periods07012025  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'plp_es_code') AS plp_es_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'plp_lp_id') AS plp_lp_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'plp_plt_id') AS plp_plt_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'plp_cp_id') AS plp_cp_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'plp_grp_id') AS plp_grp_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'plp_id')    AS plp_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'plp_bf_days') AS plp_bf_days,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'plp_entitled_days') AS plp_entitled_days,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'plp_remaining_bf_days') AS plp_remaining_bf_days,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'plp_remaining_entitled_days') AS plp_remaining_entitled_days,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'plp_earned_days') AS plp_earned_days,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'plp_excess_days') AS plp_excess_days,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'plp_encashed_days') AS plp_encashed_days,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'plp_balance_days') AS plp_balance_days,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'plp_cf_days') AS plp_cf_days,
  JSONExtractString(if(op = 'd', before_data, after_data), 'plp_date') AS plp_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'plp_start_date') AS plp_start_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'plp_end_date') AS plp_end_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'plp_current') AS plp_current,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'plp_leave_allowance') AS plp_leave_allowance,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'hpe_personnel_leave_periods07012025'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
