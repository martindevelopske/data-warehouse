-- source: stg_geminiadebtorsbackup  pk: accountcode
SELECT
  accountcode,
  accounttype,
  commpaid,
  transactiondate,
  dbtype,
  ourref,
  trantype,
  yourref,
  payfor,
  policyno,
  insured,
  transactionamt,
  sduty,
  tlevy,
  phcf,
  grossamt,
  wtax,
  comm,
  netamount,
  settlement,
  balance,
  clientcode,
  code,
  mtranno,
  loaded,
  clientid,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY accountcode ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_geminiadebtorsbackup') }}
ORDER BY accountcode, valid_from
