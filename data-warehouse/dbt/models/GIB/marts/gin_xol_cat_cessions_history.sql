-- source: stg_gin_xol_cat_cessions  pk: xolcat_code
SELECT
  xolcat_code,
  xolcat_xols_code,
  xolcat_cat_code,
  xolcat_cat_sht_desc,
  xolcat_year,
  xolcat_amount,
  xolcat_xas_code,
  xolcat_xol_code,
  xolcat_layer,
  xolcat_tocede,
  xolcat_excess,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY xolcat_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_xol_cat_cessions') }}
ORDER BY xolcat_code, valid_from
