-- source: GIB.tq_gis.load_std  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'year')      AS year,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'period')    AS period,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trn_date') AS trn_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pdt')       AS pdt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cls')       AS cls,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gamt')      AS gamt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gcom')      AS gcom,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'extras')    AS extras,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tlevy')     AS tlevy,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'man_amt')   AS man_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'man_com')   AS man_com,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'q_amt')     AS q_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'q_com')     AS q_com,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'f_amt')     AS f_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'f_com')     AS f_com,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sp1_amt')   AS sp1_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sp1_com')   AS sp1_com,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sp2_amt')   AS sp2_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sp2_com')   AS sp2_com,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'n_amt')     AS n_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'a_pro_code') AS a_pro_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'a_cur_rate') AS a_cur_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'a_cur_code') AS a_cur_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'load_std'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
