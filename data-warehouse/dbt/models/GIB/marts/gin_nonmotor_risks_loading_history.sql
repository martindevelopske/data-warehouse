-- source: stg_gin_nonmotor_risks_loading  pk: code
SELECT
  code,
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
  pollcode,
  load,
  remarks,
  insuredcode,
  sclcode,
  bindcode,
  covtcode,
  covtshtdesc,
  ipucode,
  batchno,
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
FROM {{ ref('stg_gin_nonmotor_risks_loading') }}
ORDER BY code, valid_from
