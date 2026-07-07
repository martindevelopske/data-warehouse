-- source: stg_gin_stock_float_sch  pk: sfs_code
SELECT
  sfs_code,
  sfs_ipu_code,
  sfs_property_insured,
  sfs_territorial_limits,
  sfs_est_turnover,
  sfs_basis_of_valuation,
  sfs_deductible,
  sfs_qr_code,
  sfs_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sfs_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_stock_float_sch') }}
ORDER BY sfs_code, valid_from
