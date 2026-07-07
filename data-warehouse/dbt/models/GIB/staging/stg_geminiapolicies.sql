-- source: GIB.tq_gis.geminiapolicies  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'policyno') AS policyno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tqpolicyno') AS tqpolicyno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'txnno')     AS txnno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'endorsementno') AS endorsementno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'drcrno')   AS drcrno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'authorized') AS authorized,
  JSONExtractString(if(op = 'd', before_data, after_data), 'binder')   AS binder,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'productcode') AS productcode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policybranch') AS policybranch,
  JSONExtractString(if(op = 'd', before_data, after_data), 'effectivedate') AS effectivedate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'expirydate') AS expirydate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'currency') AS currency,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'currencyrate') AS currencyrate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'currencyfixed') AS currencyfixed,
  JSONExtractString(if(op = 'd', before_data, after_data), 'inceptiondate') AS inceptiondate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clientno')  AS clientno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'oldagentcode') AS oldagentcode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'newagentcode') AS newagentcode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policystatus') AS policystatus,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policyrenewable') AS policyrenewable,
  JSONExtractString(if(op = 'd', before_data, after_data), 'renewaldate') AS renewaldate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'facpolicy') AS facpolicy,
  JSONExtractString(if(op = 'd', before_data, after_data), 'postedby') AS postedby,
  JSONExtractString(if(op = 'd', before_data, after_data), 'postedon') AS postedon,
  JSONExtractString(if(op = 'd', before_data, after_data), 'coinsurance') AS coinsurance,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'coinsurancepercent') AS coinsurancepercent,
  JSONExtractString(if(op = 'd', before_data, after_data), 'coinsuranceleader') AS coinsuranceleader,
  JSONExtractString(if(op = 'd', before_data, after_data), 'loaded')   AS loaded,
  JSONExtractString(if(op = 'd', before_data, after_data), 'msg')      AS msg,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'geminiapolicies'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
