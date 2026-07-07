-- source: stg_gin_xol_treaty_summary  pk: xtrtsum_xol_code
SELECT
  xtrtsum_xol_code,
  xtrtsum_fiscal_year,
  xtrtsum_gross_paid,
  xtrtsum_gross_resv,
  xtrtsum_paid_trt_share,
  xtrtsum_resv_trt_share,
  xtrtsum_xols_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY xtrtsum_xol_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_xol_treaty_summary') }}
ORDER BY xtrtsum_xol_code, valid_from
