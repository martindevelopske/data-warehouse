-- source: stg_gin_web_premier_dependants  pk: gpd_gpg_code
SELECT
  gpd_gpg_code,
  dependant_code,
  relation_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gpd_gpg_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_premier_dependants') }}
ORDER BY gpd_gpg_code, valid_from
