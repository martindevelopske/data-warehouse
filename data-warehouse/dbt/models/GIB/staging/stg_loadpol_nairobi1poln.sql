-- source: GIB.tq_gis.loadpol_nairobi1poln  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'gin_policynumber') AS gin_policynumber,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gin_classcode') AS gin_classcode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gin_subcode') AS gin_subcode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gin_coverdatefrom') AS gin_coverdatefrom,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gin_coverdateto') AS gin_coverdateto,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gin_inceptiondate') AS gin_inceptiondate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gin_initialdateto') AS gin_initialdateto,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gin_clientcode') AS gin_clientcode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gin_agentcode') AS gin_agentcode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gin_policystatus') AS gin_policystatus,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gin_policyrenewable') AS gin_policyrenewable,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gin_initialsuminsure') AS gin_initialsuminsure,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gin_suminsured') AS gin_suminsured,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gin_tygrosspremium') AS gin_tygrosspremium,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gin_lygrosspremium') AS gin_lygrosspremium,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gin_traininglevy') AS gin_traininglevy,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gin_phcfund') AS gin_phcfund,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gin_stampduty') AS gin_stampduty,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gin_netpremium') AS gin_netpremium,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gin_futureannualprem') AS gin_futureannualprem,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gin_facultativepolic') AS gin_facultativepolic,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gin_postedby') AS gin_postedby,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gin_postedon') AS gin_postedon,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'loadpol_nairobi1poln'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
