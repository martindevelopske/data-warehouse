-- source: GIB.tq_gis.ik_trf_debtors_check  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trnno')     AS trnno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'shtdes')   AS shtdes,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trndate')  AS trndate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tob')      AS tob,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dc')       AS dc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ty')       AS ty,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policyno') AS policyno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'endno')    AS endno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bc_amt')    AS bc_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agtcom')    AS agtcom,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'whtax')     AS whtax,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sduty')     AS sduty,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tlevy')     AS tlevy,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'extras')    AS extras,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'settled')   AS settled,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'netdue')    AS netdue,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rowno')     AS rowno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'otherref') AS otherref,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agn_act_code') AS agn_act_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agn_code')  AS agn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agn_sht_desc') AS agn_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'loaded')   AS loaded,
  JSONExtractString(if(op = 'd', before_data, after_data), 'remarks')  AS remarks,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gis_mtran_no') AS gis_mtran_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'surname')  AS surname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'othernames') AS othernames,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gis_mtran_cr_no') AS gis_mtran_cr_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'ik_trf_debtors_check'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
