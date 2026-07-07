-- source: stg_bcm_teams  pk: team_name
SELECT
  team_name,
  team_leader,
  alt_t_leader,
  alt_work_space,
  max_staff_ds,
  team_code,
  bo_staff,
  fo_staff,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY team_name ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_bcm_teams') }}
ORDER BY team_name, valid_from
