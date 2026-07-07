-- source: stg_gin_indar_deductable_b_sch  pk: debs_code
SELECT
  debs_code,
  debs_ipu_code,
  debs_deductible,
  debs_indemnity_prd,
  debs_qr_code,
  debs_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY debs_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_indar_deductable_b_sch') }}
ORDER BY debs_code, valid_from
