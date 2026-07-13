-- source: stg_tqc_sys_mod_subunits  pk: tsms_code
SELECT
  tsms_code,
  tsms_tsm_code,
  tsms_sht_desc,
  tsms_desc,
  tsms_order,
  tsms_prod_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tsms_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_sys_mod_subunits') }}
ORDER BY tsms_code, valid_from
