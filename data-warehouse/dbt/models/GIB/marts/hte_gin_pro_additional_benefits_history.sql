-- source: stg_hte_gin_pro_additional_benefits  pk: rn_
SELECT
  rn_,
  pab_code,
  pab_cover_limit,
  pab_pro_code,
  pab_desc,
  pab_limit_of_cover,
  pab_pro_sht_desc,
  pab_sht_desc,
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
FROM {{ ref('stg_hte_gin_pro_additional_benefits') }}
ORDER BY rn_, valid_from
