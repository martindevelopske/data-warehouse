-- source: GIB.tq_gis.withtax_cleanup  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pr_pol_batch_no') AS pr_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'branch')   AS branch,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdt')      AS pdt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trndate')  AS trndate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trnno')    AS trnno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tob')      AS tob,
  JSONExtractString(if(op = 'd', before_data, after_data), 'endno')    AS endno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agency')   AS agency,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policy')   AS policy,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bcom')      AS bcom,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grsprem')   AS grsprem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'man')       AS man,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qst')       AS qst,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fst')       AS fst,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sst')       AS sst,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fac')       AS fac,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'own')       AS own,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wht')       AS wht,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'acctype')   AS acctype,
  JSONExtractString(if(op = 'd', before_data, after_data), 'accid')    AS accid,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wthtxrate') AS wthtxrate,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'withtax_cleanup'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
