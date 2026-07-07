-- source: stg_vehicle_details_tbl  pk: policyno
SELECT
  policyno,
  endorsementno,
  subclass,
  insured,
  intermediary,
  riskid,
  certno,
  suminsured,
  premium,
  effwet,
  effectivewef,
  effectivewet,
  covertype,
  vehmake,
  vehmodel,
  clientpin,
  postaladdress,
  passportno,
  clientidno,
  chassis,
  engine,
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
FROM {{ ref('stg_vehicle_details_tbl') }}
ORDER BY policyno, valid_from
