-- source: stg_gin_web_premier_grouping  pk: gpg_code
SELECT
  gpg_code,
  gpg_name,
  gpg_desc,
  gpg_sect_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gpg_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_premier_grouping') }}
ORDER BY gpg_code, valid_from
