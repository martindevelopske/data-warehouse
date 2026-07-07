-- source: stg_pa_policy_cleanup3  pk: policyno
SELECT
  policyno,
  agent,
  clntid,
  clnt,
  premamt,
  allocamt,
  regamt,
  diffamt,
  transyr,
  transuwyr,
  curruwy,
  cnt,
  regfact,
  adjamt,
  batchno,
  cleaned,
  newbatch,
  prem,
  prev_batch_no,
  code,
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
FROM {{ ref('stg_pa_policy_cleanup3') }}
ORDER BY policyno, valid_from
