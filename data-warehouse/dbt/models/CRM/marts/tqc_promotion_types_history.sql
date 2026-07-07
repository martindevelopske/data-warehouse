-- source: stg_tqc_promotion_types  pk: prom_code
SELECT
  prom_code,
  prom_type,
  prom_desc,
  prom_prefix,
  prom_promote,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY prom_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_promotion_types') }}
ORDER BY prom_code, valid_from
