-- source: stg_aki_policy_schedule_tb  pk: policyno
SELECT
  policyno,
  endorsementno,
  certificateno,
  vehicleregistrationno,
  premiumamount,
  windscreeninsuredflag,
  windscreeninsuredamount,
  radiocassetteinsuredflag,
  radiocassetteinsuredamount,
  product,
  indstrcode,
  itemdesc,
  value,
  riskfap,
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
FROM {{ ref('stg_aki_policy_schedule_tb') }}
ORDER BY policyno, valid_from
