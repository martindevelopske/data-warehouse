-- source: GIB.tq_gis.gin_arrangmnt_facoblig  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'afob_code') AS afob_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'afob_as_code') AS afob_as_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'afob_comm_rate') AS afob_comm_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'afob_max_si_limit') AS afob_max_si_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'afob_agn_code') AS afob_agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'afob_cession_rate') AS afob_cession_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'afob_prof_comm') AS afob_prof_comm,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_arrangmnt_facoblig'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
