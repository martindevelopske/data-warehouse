-- source: stg_gin_indar_deductable_a_sch  pk: ded_code
SELECT
  ded_code,
  ded_ipu_code,
  ded_deductible,
  ded_other_deductibles,
  ded_qr_code,
  ded_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ded_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_indar_deductable_a_sch') }}
ORDER BY ded_code, valid_from
