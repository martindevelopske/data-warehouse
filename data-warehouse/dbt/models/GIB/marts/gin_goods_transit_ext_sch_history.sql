-- source: stg_gin_goods_transit_ext_sch  pk: ggtes_code
SELECT
  ggtes_code,
  ggtes_ipu_code,
  ggtes_decription,
  ggtes_si,
  ggtes_qr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ggtes_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_goods_transit_ext_sch') }}
ORDER BY ggtes_code, valid_from
