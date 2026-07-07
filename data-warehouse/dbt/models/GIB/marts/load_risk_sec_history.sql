-- source: stg_load_risk_sec  pk: policy_no_pom
SELECT
  policy_no_pom,
  rsk,
  rskno,
  prl,
  sect,
  si,
  adj_rate,
  sec_fap,
  ty,
  sec_desc,
  id,
  sec_batchno,
  sec_scl,
  a_code,
  a_ipu_code,
  a_sect_code,
  a_sect_sht_desc,
  a_row_num,
  a_calc_group,
  a_prem_rate,
  a_rate_type,
  a_rate_desc,
  a_sect_type,
  a_rate_div_fact,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY policy_no_pom ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_load_risk_sec') }}
ORDER BY policy_no_pom, valid_from
