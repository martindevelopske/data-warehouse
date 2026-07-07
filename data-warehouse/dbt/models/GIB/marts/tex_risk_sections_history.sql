-- source: stg_tex_risk_sections  pk: rs_code
SELECT
  rs_code,
  rs_desc,
  rs_limit_amt,
  rs_prem_amt,
  rs_sect_sht_desc,
  rs_sect_type,
  tip_risk_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rs_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tex_risk_sections') }}
ORDER BY rs_code, valid_from
