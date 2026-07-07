-- source: stg_gin_prem_rates_table  pk: grp_code
SELECT
  grp_code,
  grp_desc,
  grp_data,
  grp_row,
  grp_column,
  grp_type,
  grp_col,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY grp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_prem_rates_table') }}
ORDER BY grp_code, valid_from
