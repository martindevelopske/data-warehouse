-- source: stg_load_risk  pk: policy_rsk
SELECT
  policy_rsk,
  zone,
  accumulatio,
  risk_index_rsk,
  risk_schedule_1_rsk,
  risk_schedule_2_rsk,
  risk_schedule_3_rsk,
  id,
  batchno,
  polin_cd,
  scl,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY policy_rsk ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_load_risk') }}
ORDER BY policy_rsk, valid_from
