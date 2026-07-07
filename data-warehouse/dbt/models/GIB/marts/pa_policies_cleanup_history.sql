-- source: stg_pa_policies_cleanup  pk: tbcode
SELECT
  tbcode,
  fmscnt,
  giscnt,
  receiptno,
  oldpolicy,
  policyno,
  rcptamount,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tbcode ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_pa_policies_cleanup') }}
ORDER BY tbcode, valid_from
