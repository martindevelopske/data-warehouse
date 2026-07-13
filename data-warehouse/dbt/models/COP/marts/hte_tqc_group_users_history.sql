-- source: stg_hte_tqc_group_users  pk: rn_
SELECT
  rn_,
  gusr_code,
  gusr_created_date,
  gusr_grp_usr_code,
  gusr_modified_date,
  gusr_usr_code,
  grp_name,
  gusr_created_by,
  gusr_modified_by,
  gusr_team_leader,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rn_ ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_hte_tqc_group_users') }}
ORDER BY rn_, valid_from
