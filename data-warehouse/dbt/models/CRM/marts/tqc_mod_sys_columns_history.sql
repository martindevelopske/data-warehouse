-- source: stg_tqc_mod_sys_columns  pk: tmsc_code
SELECT
  tmsc_code,
  tmsc_column_name,
  tmsc_table_name,
  tmsc_desc,
  tmsc_sys_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tmsc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_mod_sys_columns') }}
ORDER BY tmsc_code, valid_from
