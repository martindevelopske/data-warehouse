-- source: stg_gin_motor_risks_loadingbackup  pk: policyno
SELECT
  policyno,
  tqpolicyno,
  subclasscode,
  insured,
  txnno,
  covertype,
  riskid,
  coverfrom,
  coverto,
  suminsured,
  maxexposure,
  grossprem,
  make,
  modelno,
  bodytype,
  engno,
  chassisno,
  logno,
  yom,
  cubiccap,
  fueltype,
  colour,
  seatcap,
  pollcode,
  load,
  remarks,
  insuredcode,
  sclcode,
  bindcode,
  covtcode,
  covtshtdesc,
  code,
  ipucode,
  riskdescription,
  batchno,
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
FROM {{ ref('stg_gin_motor_risks_loadingbackup') }}
ORDER BY policyno, valid_from
