-- source: stg_hpe_personnel_leave_periods07012025  pk: plp_es_code
SELECT
  plp_es_code,
  plp_lp_id,
  plp_plt_id,
  plp_cp_id,
  plp_grp_id,
  plp_id,
  plp_bf_days,
  plp_entitled_days,
  plp_remaining_bf_days,
  plp_remaining_entitled_days,
  plp_earned_days,
  plp_excess_days,
  plp_encashed_days,
  plp_balance_days,
  plp_cf_days,
  plp_date,
  plp_start_date,
  plp_end_date,
  plp_current,
  plp_leave_allowance,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY plp_es_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_hpe_personnel_leave_periods07012025') }}
ORDER BY plp_es_code, valid_from
