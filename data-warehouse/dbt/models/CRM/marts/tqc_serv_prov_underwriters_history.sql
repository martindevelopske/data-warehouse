-- source: stg_tqc_serv_prov_underwriters  pk: spu_code
SELECT
  spu_code,
  spu_agn_code,
  spu_agn_name,
  spu_spr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY spu_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_serv_prov_underwriters') }}
ORDER BY spu_code, valid_from
