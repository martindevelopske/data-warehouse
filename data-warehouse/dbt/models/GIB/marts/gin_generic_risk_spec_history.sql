-- source: stg_gin_generic_risk_spec  pk: gens_code
SELECT
  gens_code,
  gens_ipu_code,
  gens_ipp_code,
  gens_col1,
  gens_col2,
  gens_col3,
  gens_col4,
  gens_col5,
  gens_col6,
  gens_col7,
  gens_col8,
  gens_col9,
  gens_col10,
  gens_col11,
  gens_col12,
  gens_col13,
  gens_col14,
  gens_col15,
  gens_col16,
  gens_col17,
  gens_col18,
  gens_col19,
  gens_col20,
  gens_col21,
  gens_col22,
  gens_col23,
  gens_col24,
  gens_col25,
  gens_col26,
  gens_col27,
  gens_col28,
  gens_col29,
  gens_col30,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gens_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_generic_risk_spec') }}
ORDER BY gens_code, valid_from
