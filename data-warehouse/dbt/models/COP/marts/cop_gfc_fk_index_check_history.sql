-- source: stg_gfc_fk_index_check  pk: table_name
SELECT
  table_name,
  owner,
  constraint_name,
  r_owner,
  r_table_name,
  r_constraint_name,
  i_index_owner,
  i_index_name,
  i_status,
  i_column_list,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY table_name ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_cop_gfc_fk_index_check') }}
ORDER BY table_name, valid_from
