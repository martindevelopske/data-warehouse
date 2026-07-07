-- source: stg_tqc_group_users  pk: gusr_code
SELECT
  gusr_code,
  gusr_grp_usr_code,
  gusr_usr_code,
  grp_name,
  gusr_team_leader,
  gusr_modified_date,
  gusr_modified_by,
  gusr_created_by,
  gusr_created_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gusr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_group_users') }}
ORDER BY gusr_code, valid_from
