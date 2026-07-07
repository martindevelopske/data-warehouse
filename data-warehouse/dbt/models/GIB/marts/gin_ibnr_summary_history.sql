-- source: stg_gin_ibnr_summary  pk: ibnr_code
SELECT
  ibnr_code,
  ibnr_uirans_code,
  ibnr_scl_code,
  ibnr_brn_code,
  ibnr_cur_code,
  ibnr_grs_prem,
  ibnr_man_prem,
  ibnr_quota_prem,
  ibnr_fstsup_prem,
  ibnr_secsup_prem,
  ibnr_facre_prem,
  ibnr_own_prem,
  ibnr_prev_ibnr_code,
  ibnr_cur_rate,
  ibnr_gross_premium,
  ibnr_facre_obibnr_tot,
  ibnr_pool_ibnr_tot,
  ibnr_own_ibnr_tot,
  ibnr_facre_ibnr_tot,
  ibnr_secsup_ibnr_tot,
  ibnr_quota_ibnr_tot,
  ibnr_grs_ibnr_tot,
  ibnr_fstsup_ibnr_tot,
  ibnr_man_ibnr_tot,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ibnr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_ibnr_summary') }}
ORDER BY ibnr_code, valid_from
