-- source: stg_geminiadebtors  pk: code
SELECT
  code,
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
  mtranno,
  loaded,
  clientid,
  allocated,
  commloaded,
  newclntcode,
  newshtdesc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_geminiadebtors') }}
ORDER BY code, valid_from
