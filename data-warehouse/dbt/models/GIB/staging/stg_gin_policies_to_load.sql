-- source: GIB.tq_gis.gin_policies_to_load  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'policyno') AS policyno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'coinpolicy') AS coinpolicy,
  JSONExtractString(if(op = 'd', before_data, after_data), 'productcode') AS productcode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'newprodcode') AS newprodcode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'brncode')  AS brncode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'coverdatefrom') AS coverdatefrom,
  JSONExtractString(if(op = 'd', before_data, after_data), 'coverdateto') AS coverdateto,
  JSONExtractString(if(op = 'd', before_data, after_data), 'currency') AS currency,
  JSONExtractString(if(op = 'd', before_data, after_data), 'inceptiondate') AS inceptiondate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clientcode') AS clientcode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agentcode') AS agentcode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policyrenewable') AS policyrenewable,
  JSONExtractString(if(op = 'd', before_data, after_data), 'renewaldate') AS renewaldate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'insuredname') AS insuredname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'riskid')   AS riskid,
  JSONExtractString(if(op = 'd', before_data, after_data), 'subclasscode') AS subclasscode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'covertype') AS covertype,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'suminsured') AS suminsured,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grossprem') AS grossprem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fap')       AS fap,
  JSONExtractString(if(op = 'd', before_data, after_data), 'facultpolicy') AS facultpolicy,
  JSONExtractString(if(op = 'd', before_data, after_data), 'loaded')   AS loaded,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'poll_code') AS poll_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'polstatus') AS polstatus,
  JSONExtractString(if(op = 'd', before_data, after_data), 'loadedby') AS loadedby,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_policies_to_load'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
