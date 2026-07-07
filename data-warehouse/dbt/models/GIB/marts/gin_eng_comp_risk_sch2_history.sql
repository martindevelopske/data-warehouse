-- source: stg_gin_eng_comp_risk_sch2  pk: ecs_code
SELECT
  ecs_code,
  ecs_ipu_code,
  ecs_limit_desc,
  ecs_limt_amt,
  ecs_itemno,
  ecs_qr_code,
  ecs_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ecs_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_eng_comp_risk_sch2') }}
ORDER BY ecs_code, valid_from
