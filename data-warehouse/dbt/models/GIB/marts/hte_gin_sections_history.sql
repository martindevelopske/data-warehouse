-- source: stg_hte_gin_sections  pk: rn_
SELECT
  rn_,
  sect_cla_code,
  sect_type,
  sect_code,
  sect_sht_desc,
  sect_desc,
  sect_excess_details,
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
FROM {{ ref('stg_hte_gin_sections') }}
ORDER BY rn_, valid_from
