-- source: stg_gin_policies_to_load  pk: policyno
SELECT
  policyno,
  coinpolicy,
  productcode,
  newprodcode,
  brncode,
  coverdatefrom,
  coverdateto,
  currency,
  inceptiondate,
  clientcode,
  agentcode,
  policyrenewable,
  renewaldate,
  insuredname,
  riskid,
  subclasscode,
  covertype,
  suminsured,
  grossprem,
  fap,
  facultpolicy,
  loaded,
  poll_code,
  polstatus,
  loadedby,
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
FROM {{ ref('stg_gin_policies_to_load') }}
ORDER BY policyno, valid_from
