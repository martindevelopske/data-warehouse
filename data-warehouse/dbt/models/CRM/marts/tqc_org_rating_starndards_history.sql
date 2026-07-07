-- source: stg_tqc_org_rating_starndards  pk: ors_code
SELECT
  ors_code,
  ors_desc,
  ors_rorg_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ors_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_org_rating_starndards') }}
ORDER BY ors_code, valid_from
