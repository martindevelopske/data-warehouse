-- source: stg_union_policies_usbs_locations  pk: sn
SELECT
  sn,
  policyno,
  endorsno,
  transtype,
  classes,
  drcrno,
  insured,
  intermediary,
  coverperiod,
  suminsured,
  premium,
  commission,
  vat,
  orc,
  newsbu,
  spoke,
  coveragearea,
  locations,
  coverageid,
  locationid,
  batchno,
  loaded,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sn ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_union_policies_usbs_locations') }}
ORDER BY sn, valid_from
