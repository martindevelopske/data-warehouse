-- source: stg_gin_xol_prem_adjustments  pk: xpa_xols_code
SELECT
  xpa_xols_code,
  xpa_min_deposit,
  xpa_adjustment,
  xpa_retained_prem,
  xpa_fiscal_year,
  xpa_actual_prem,
  xpa_period_prem,
  xpa_rate,
  xpa_code,
  xpa_authorized,
  xpa_auth_date,
  xpa_authorized_by,
  xpa_date,
  xpa_xas_code,
  xpa_scl_code,
  xpa_ggt_trans_no,
  xpa_net_paid_claim,
  xpa_net_os_claim,
  xpa_comp_adj_rate,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY xpa_xols_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_xol_prem_adjustments') }}
ORDER BY xpa_xols_code, valid_from
