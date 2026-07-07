-- source: stg_gin_shield_sch  pk: sch_code
SELECT
  sch_code,
  sch_ipu_code,
  sch_qr_code,
  sch_qsr_code,
  sch_beneficiary_name,
  sch_rel_to_insured,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sch_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_shield_sch') }}
ORDER BY sch_code, valid_from
