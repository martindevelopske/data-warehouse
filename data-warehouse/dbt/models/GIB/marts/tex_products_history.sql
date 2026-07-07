-- source: stg_tex_products  pk: pro_code
SELECT
  pro_code,
  pro_post_txn_to_regulator,
  pro_sht_desc,
  pro_desc,
  pro_regulator_sch_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pro_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tex_products') }}
ORDER BY pro_code, valid_from
