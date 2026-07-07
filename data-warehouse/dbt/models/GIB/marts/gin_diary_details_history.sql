-- source: stg_gin_diary_details  pk: diad_code
SELECT
  diad_code,
  diad_task,
  diad_log_dt,
  diad_action_expt_dt,
  diad_action_actual_dt,
  diad_reminder_dt,
  diad_pct_complete,
  diad_remarks,
  diad_pol_ren_endos_no,
  diad_cmb_claim_no,
  diad_usr_name,
  diad_pol_client_policy_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY diad_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_diary_details') }}
ORDER BY diad_code, valid_from
