-- source: stg_gin_fidelity_grnt_category_sch  pk: fgcs_code
SELECT
  fgcs_code,
  fgcs_ipu_code,
  fgcs_category,
  fgcs_person_limit,
  fgcs_other_limit,
  fgcs_qr_code,
  fgcs_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY fgcs_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_fidelity_grnt_category_sch') }}
ORDER BY fgcs_code, valid_from
