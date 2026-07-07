-- source: stg_gin_busin_fidelity_grnt_sch  pk: bfgs_code
SELECT
  bfgs_code,
  bfgs_ipu_code,
  bfgs_insureds,
  bfgs_occupation,
  bfgs_si,
  bfgs_item_no,
  bfgs_qr_code,
  bfgs_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bfgs_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_busin_fidelity_grnt_sch') }}
ORDER BY bfgs_code, valid_from
