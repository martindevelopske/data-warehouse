-- source: stg_geminiapoliciescorctdate  pk: policyno
SELECT
  policyno,
  tqpolicyno,
  txnno,
  endorsementno,
  drcrno,
  authorized,
  binder,
  productcode,
  policybranch,
  effectivedate,
  expirydate,
  currency,
  currencyrate,
  currencyfixed,
  inceptiondate,
  clientno,
  oldagentcode,
  newagentcode,
  policystatus,
  policyrenewable,
  renewaldate,
  facpolicy,
  postedby,
  postedon,
  coinsurance,
  coinsurancepercent,
  coinsuranceleader,
  loaded,
  msg,
  batchno,
  polcoverfrom,
  polcoverto,
  polrenewaldate,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY policyno ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_geminiapoliciescorctdate') }}
ORDER BY policyno, valid_from
