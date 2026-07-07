-- source: stg_hte_gin_screen_dst_level  pk: rn_
SELECT
  rn_,
  dsl_code,
  dsl_level_no,
  dsl_screen_id,
  dsl_level_name,
  dsl_table_fk_seq,
  dsl_table_name,
  dsl_table_prefix,
  dsl_tbl_lvl_qry,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rn_ ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_hte_gin_screen_dst_level') }}
ORDER BY rn_, valid_from
