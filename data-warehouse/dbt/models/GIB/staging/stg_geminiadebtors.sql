-- source: GIB.tq_gis.geminiadebtors  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'accountcode') AS accountcode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'accounttype') AS accounttype,
  JSONExtractString(if(op = 'd', before_data, after_data), 'commpaid') AS commpaid,
  JSONExtractString(if(op = 'd', before_data, after_data), 'transactiondate') AS transactiondate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dbtype')   AS dbtype,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ourref')    AS ourref,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trantype') AS trantype,
  JSONExtractString(if(op = 'd', before_data, after_data), 'yourref')  AS yourref,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'payfor')    AS payfor,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policyno') AS policyno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'insured')  AS insured,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'transactionamt') AS transactionamt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sduty')     AS sduty,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tlevy')     AS tlevy,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'phcf')      AS phcf,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grossamt')  AS grossamt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wtax')      AS wtax,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'comm')      AS comm,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'netamount') AS netamount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'settlement') AS settlement,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'balance')   AS balance,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clientcode') AS clientcode,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'code')      AS code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtranno')   AS mtranno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'loaded')   AS loaded,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clientid') AS clientid,
  JSONExtractString(if(op = 'd', before_data, after_data), 'allocated') AS allocated,
  JSONExtractString(if(op = 'd', before_data, after_data), 'commloaded') AS commloaded,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'newclntcode') AS newclntcode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'newshtdesc') AS newshtdesc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'geminiadebtors'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
