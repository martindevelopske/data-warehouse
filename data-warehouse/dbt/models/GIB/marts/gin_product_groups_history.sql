-- source: stg_gin_product_groups  pk: prg_code
SELECT
  prg_code,
  prg_descn,
  prg_type,
  prg_sht_desc,
  prg_stamp,
  prg_organization_code,
  prg_image,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY prg_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_product_groups') }}
ORDER BY prg_code, valid_from
