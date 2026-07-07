-- source: stg_gin_sys_mod_subunits  pk: gsms_code
SELECT
  gsms_code,
  gsms_gsm_code,
  gsms_sht_desc,
  gsms_desc,
  gsms_order,
  gsms_scl_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gsms_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_sys_mod_subunits') }}
ORDER BY gsms_code, valid_from
