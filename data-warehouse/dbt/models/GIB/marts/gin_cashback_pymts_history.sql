-- source: stg_gin_cashback_pymts  pk: cashp_code
SELECT
  cashp_code,
  cashp_date,
  cashp_policy_no,
  cashp_batch_no,
  cashp_agnt_agent_code,
  cashp_prp_code,
  cashp_brn_code,
  cashp_cur_code,
  cashp_pro_code,
  cashp_tot_endos_diff_amt,
  cashp_tot_fap,
  cashp_cashback_rate,
  cashp_cashback_amt,
  cashp_authorized,
  cashp_authorized_date,
  cashp_authorized_by,
  cashp_paid,
  cashp_withdrawn,
  cashp_withdrawn_date,
  cashp_withdrawn_by,
  cashp_checked,
  cashp_drcr_no,
  cashp_payee,
  cashp_parent_code,
  cashp_prepared,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cashp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_cashback_pymts') }}
ORDER BY cashp_code, valid_from
