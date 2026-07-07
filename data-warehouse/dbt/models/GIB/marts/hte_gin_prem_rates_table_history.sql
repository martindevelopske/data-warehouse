-- source: stg_hte_gin_prem_rates_table  pk: rn_
SELECT
  rn_,
  grp_code,
  grp_col,
  grp_column,
  grp_desc,
  grp_row,
  grp_type,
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
FROM {{ ref('stg_hte_gin_prem_rates_table') }}
ORDER BY rn_, valid_from
