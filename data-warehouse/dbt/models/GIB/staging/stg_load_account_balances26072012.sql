-- source: GIB.tq_gis.load_account_balances26072012  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'branch')    AS branch,
  JSONExtractString(if(op = 'd', before_data, after_data), 'account')  AS account,
  JSONExtractString(if(op = 'd', before_data, after_data), 'name')     AS name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'amnt_30_days') AS amnt_30_days,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'amnt_60_days') AS amnt_60_days,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'amnt_90_days') AS amnt_90_days,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'over_90_days') AS over_90_days,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'total')     AS total,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agn_code')  AS agn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gis_account') AS gis_account,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ready')    AS ready,
  JSONExtractString(if(op = 'd', before_data, after_data), 'type')     AS type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'systm')    AS systm,
  JSONExtractString(if(op = 'd', before_data, after_data), 'acc_type') AS acc_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'posted')   AS posted,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'act_code')  AS act_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'origin')   AS origin,
  JSONExtractString(if(op = 'd', before_data, after_data), 'address')  AS address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'city')     AS city,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pin')      AS pin,
  JSONExtractString(if(op = 'd', before_data, after_data), 'contractperson') AS contractperson,
  JSONExtractString(if(op = 'd', before_data, after_data), 'phone')    AS phone,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fax')      AS fax,
  JSONExtractString(if(op = 'd', before_data, after_data), 'email')    AS email,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wef')      AS wef,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'current_amt') AS current_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'over_120_days') AS over_120_days,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'unallocated_cash') AS unallocated_cash,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bal_eff_date') AS bal_eff_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'lab_code')  AS lab_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'load_account_balances26072012'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
