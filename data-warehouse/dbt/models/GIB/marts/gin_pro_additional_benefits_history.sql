-- source: stg_gin_pro_additional_benefits  pk: pab_code
SELECT
  pab_code,
  pab_sht_desc,
  pab_desc,
  pab_pro_sht_desc,
  pab_pro_code,
  pab_cover_limit,
  pab_limit_of_cover,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pab_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_pro_additional_benefits') }}
ORDER BY pab_code, valid_from
