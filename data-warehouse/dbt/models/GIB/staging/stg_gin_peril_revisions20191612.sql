-- source: GIB.tq_gis.gin_peril_revisions20191612  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'perrev_code') AS perrev_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'perrev_per_code') AS perrev_per_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'perrev_type') AS perrev_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'perrev_amount') AS perrev_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'perrev_ggt_trans_no') AS perrev_ggt_trans_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'perrev_btr_trans_code') AS perrev_btr_trans_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'perrev_clmrev_code') AS perrev_clmrev_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'perrev_coin_amnt') AS perrev_coin_amnt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'perrev_clmp_code') AS perrev_clmp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'perrev_liab_admission') AS perrev_liab_admission,
  JSONExtractString(if(op = 'd', before_data, after_data), 'perrev_liab_date') AS perrev_liab_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_peril_revisions20191612'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
