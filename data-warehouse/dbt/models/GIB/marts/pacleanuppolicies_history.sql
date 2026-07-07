-- source: stg_pacleanuppolicies  pk: batchno
SELECT
  batchno,
  policyno,
  transdate,
  prodscht,
  prem,
  trantype,
  policystatus,
  currentstatus,
  payfreq,
  preparedby,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY batchno ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_pacleanuppolicies') }}
ORDER BY batchno, valid_from
