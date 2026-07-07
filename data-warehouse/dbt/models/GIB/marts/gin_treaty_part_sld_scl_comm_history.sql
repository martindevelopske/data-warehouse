-- source: stg_gin_treaty_part_sld_scl_comm  pk: tpssc_code
SELECT
  tpssc_code,
  tpssc_tssc_code,
  tpssc_trpa_code,
  tpssc_agn_code,
  tpssc_agn_sht_desc,
  tpssc_comp_rate,
  tpssc_comp_amnt,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tpssc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_treaty_part_sld_scl_comm') }}
ORDER BY tpssc_code, valid_from
