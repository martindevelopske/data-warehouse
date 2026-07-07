-- source: stg_asset_deploy  pk: as_dep_sno
SELECT
  as_dep_sno,
  as_dep_user_name,
  as_dep_user_staffno,
  as_dep_wef,
  as_dep_wet,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY as_dep_sno ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_asset_deploy') }}
ORDER BY as_dep_sno, valid_from
