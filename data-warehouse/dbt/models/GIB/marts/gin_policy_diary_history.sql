-- source: stg_gin_policy_diary  pk: pd_pol_policy_no
SELECT
  pd_pol_policy_no,
  pd_pol_ren_endos_no,
  pd_pol_batch_no,
  pd_item,
  pd_item_date,
  pd_tobedoneby_who,
  pd_exp_done_date,
  pd_actual_date,
  pd_done,
  pd_remarks,
  pd_user,
  pd_alp_proposal_no,
  pd_ipu_code,
  pd_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pd_pol_policy_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_policy_diary') }}
ORDER BY pd_pol_policy_no, valid_from
