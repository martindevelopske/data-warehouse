-- source: GIB.tq_gis.upr_opening_balance  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'subclasscode') AS subclasscode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'branchcode') AS branchcode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'currency') AS currency,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grossprem') AS grossprem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grosscommout') AS grosscommout,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grosscomminn') AS grosscomminn,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mantrtprem') AS mantrtprem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mantrtcomm') AS mantrtcomm,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'quotatrtprem') AS quotatrtprem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'quotatrtcomm') AS quotatrtcomm,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fstsurptrtprem') AS fstsurptrtprem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fstsurptrtcomm') AS fstsurptrtcomm,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'secondsurptrtprem') AS secondsurptrtprem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'secondsurptrtcomm') AS secondsurptrtcomm,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'facretrtprem') AS facretrtprem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'facretrtcomm') AS facretrtcomm,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'facreintrtprem') AS facreintrtprem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'facreintrtcomm') AS facreintrtcomm,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'upr')       AS upr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ucrcomout') AS ucrcomout,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ucrcommin') AS ucrcommin,
  JSONExtractString(if(op = 'd', before_data, after_data), 'loaded')   AS loaded,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'upr_opening_balance'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
