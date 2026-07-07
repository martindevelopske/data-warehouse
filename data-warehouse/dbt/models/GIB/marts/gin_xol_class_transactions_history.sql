-- source: stg_gin_xol_class_transactions  pk: xolct_scl_code
SELECT
  xolct_scl_code,
  xolct_xols_code,
  xolct_xas_code,
  xolct_xta_code,
  xolct_min_deposit,
  xolct_adjustment,
  xolct_retained_prem,
  xolct_paid_losses,
  xolct_rein_prem_tax,
  xolct_prem_tax,
  xolct_fiscal_year,
  xolct_actual_prem,
  xolct_code,
  xolct_authorized,
  xolct_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY xolct_scl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_xol_class_transactions') }}
ORDER BY xolct_scl_code, valid_from
