-- source: stg_tqc_group_category_users  pk: gtusr_code
SELECT
  gtusr_code,
  gtusr_grpt_usr_code,
  gtuser_usr_code,
  gtusr_team_leader,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gtusr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_group_category_users') }}
ORDER BY gtusr_code, valid_from
