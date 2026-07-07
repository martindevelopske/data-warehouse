-- source: stg_aki_policy_tb  pk: certificateno
SELECT
  certificateno,
  policyno,
  policyendorsementno,
  insuredpinno,
  typeofcover,
  typeofcovercode,
  coverstartdate,
  coverenddate,
  premiumamount,
  defaultingflag,
  channeltypepinno,
  channeltypecode,
  policytype,
  product,
  propertyid,
  sclindstrcode,
  scldesc,
  clntpin,
  certissuedate,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY certificateno ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_aki_policy_tb') }}
ORDER BY certificateno, valid_from
