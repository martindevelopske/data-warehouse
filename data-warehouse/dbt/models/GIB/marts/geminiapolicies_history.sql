-- source: stg_geminiapolicies  pk: txnno
SELECT
  txnno,
  policyno,
  tqpolicyno,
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
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY txnno ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_geminiapolicies') }}
ORDER BY txnno, valid_from
