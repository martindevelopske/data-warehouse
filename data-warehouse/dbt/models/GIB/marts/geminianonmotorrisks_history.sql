-- source: stg_geminianonmotorrisks  pk: oldpolicy
SELECT
  oldpolicy,
  tqpolicy,
  subclass,
  insured,
  covertype,
  txnno,
  riskid,
  riskdescr,
  coverfrom,
  coverto,
  suminsured,
  maxexposure,
  grosspremium,
  risklocation,
  riskclass,
  equakezone,
  emlbasis,
  emlvalue,
  loaded,
  code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY oldpolicy ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_geminianonmotorrisks') }}
ORDER BY oldpolicy, valid_from
