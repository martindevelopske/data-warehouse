-- source: stg_pa_negative_reg  pk: policyno
SELECT
  policyno,
  endosno,
  batchno,
  prevbatchno,
  accountno,
  uwyear,
  transactiondate,
  trantype,
  amnt,
  done,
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
FROM {{ ref('stg_pa_negative_reg') }}
ORDER BY policyno, valid_from
