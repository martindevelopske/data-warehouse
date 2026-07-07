-- source: stg_gin_prop_qout_diary  pk: pqd_alp_proposal_no
SELECT
  pqd_alp_proposal_no,
  pqd_item_date,
  pqd_item,
  pqd_tobedoneby_who,
  pqd_exp_done_date,
  pqd_actual_date,
  pqd_done,
  pqd_remarks,
  pqd_user,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pqd_alp_proposal_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_prop_qout_diary') }}
ORDER BY pqd_alp_proposal_no, valid_from
