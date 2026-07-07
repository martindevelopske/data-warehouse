-- source: stg_hte_tqc_color_schemes  pk: rn_
SELECT
  rn_,
  col_scheme_code,
  col_scheme_colors,
  col_scheme_name,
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
FROM {{ ref('stg_hte_tqc_color_schemes') }}
ORDER BY rn_, valid_from
