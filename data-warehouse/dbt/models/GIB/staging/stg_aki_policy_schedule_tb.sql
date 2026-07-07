-- source: GIB.tq_gis.aki_policy_schedule_tb  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'policyno') AS policyno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'endorsementno') AS endorsementno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'certificateno') AS certificateno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vehicleregistrationno') AS vehicleregistrationno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'premiumamount') AS premiumamount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'windscreeninsuredflag') AS windscreeninsuredflag,
  JSONExtractString(if(op = 'd', before_data, after_data), 'windscreeninsuredamount') AS windscreeninsuredamount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'radiocassetteinsuredflag') AS radiocassetteinsuredflag,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'radiocassetteinsuredamount') AS radiocassetteinsuredamount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'product')  AS product,
  JSONExtractString(if(op = 'd', before_data, after_data), 'indstrcode') AS indstrcode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'itemdesc') AS itemdesc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'value')     AS value,
  JSONExtractString(if(op = 'd', before_data, after_data), 'riskfap')  AS riskfap,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'aki_policy_schedule_tb'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
