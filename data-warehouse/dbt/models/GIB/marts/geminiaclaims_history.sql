-- source: stg_geminiaclaims  pk: oldclaimno
SELECT
  oldclaimno,
  tqclaimno,
  tqpolicyno,
  client,
  classcode,
  lossdate,
  notificationdate,
  txndate,
  causecode,
  causedescription,
  lossdesc,
  uwyear,
  currsymbl,
  currate,
  propertyid,
  os,
  paid,
  salvage,
  recoveries,
  retention,
  man,
  quota,
  surplus1,
  surplus2,
  facul,
  xol,
  xolamt,
  facob,
  totri,
  loaded,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY oldclaimno ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_geminiaclaims') }}
ORDER BY oldclaimno, valid_from
