-- source: stg_a_bi_products  pk: prg_code
SELECT
  prg_code,
  pro_sht_desc,
  pro_code,
  prg_descn,
  prg_type,
  pro_desc,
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
FROM {{ ref('stg_a_bi_products') }}
ORDER BY prg_code, valid_from
