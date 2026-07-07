-- source: GIB.tq_gis.heritage_acc_balances  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clnt_gar_id') AS clnt_gar_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gar_code') AS gar_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gar_other_names') AS gar_other_names,
  JSONExtractString(if(op = 'd', before_data, after_data), 'surname')  AS surname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gis_type') AS gis_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gis_code')  AS gis_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gis_sht_desc') AS gis_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gis_other_names') AS gis_other_names,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gis_surname') AS gis_surname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'txn_dt')   AS txn_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'narrative') AS narrative,
  JSONExtractString(if(op = 'd', before_data, after_data), 'refno')    AS refno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'other_ref') AS other_ref,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vchr_nmbr') AS vchr_nmbr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bsc_prm')   AS bsc_prm,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cmmssn')    AS cmmssn,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wthhldng_tx') AS wthhldng_tx,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'stmp_dty')  AS stmp_dty,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trnng_lvy') AS trnng_lvy,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'extrs')     AS extrs,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'settled')   AS settled,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'net_due')   AS net_due,
  JSONExtractString(if(op = 'd', before_data, after_data), 'loaded')   AS loaded,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gis_mtran_no') AS gis_mtran_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'recid')     AS recid,
  JSONExtractString(if(op = 'd', before_data, after_data), 'remarks')  AS remarks,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'heritage_acc_balances'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
