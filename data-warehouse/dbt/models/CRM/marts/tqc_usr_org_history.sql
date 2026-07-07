-- source: stg_tqc_usr_org  pk: uorg_code
SELECT
  uorg_code,
  uorg_org_code,
  uorg_usr_code,
  uorg_wef,
  uorg_wet,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY uorg_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_usr_org') }}
ORDER BY uorg_code, valid_from
