-- source: stg_bcm_team_roles  pk: team_code
SELECT
  team_code,
  staffno,
  designation,
  bcmrole,
  responsibilities,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY team_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_bcm_team_roles') }}
ORDER BY team_code, valid_from
