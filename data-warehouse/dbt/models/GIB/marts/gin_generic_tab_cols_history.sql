-- source: stg_gin_generic_tab_cols  pk: ggtc_sec_sect_code
SELECT
  ggtc_sec_sect_code,
  ggtc_sect_sht_desc,
  ggtc_sec_scl_code,
  ggtc_col_id,
  ggtc_col_desc,
  ggtc_level,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ggtc_sec_sect_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_generic_tab_cols') }}
ORDER BY ggtc_sec_sect_code, valid_from
