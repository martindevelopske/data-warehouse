-- source: stg_gin_generic_sec_spec  pk: gss_code
SELECT
  gss_code,
  gss_inp_code,
  gss_polin_code,
  gss_alp_proposal_no,
  gss_pol_policy_no,
  gss_pol_ren_endos_no,
  gss_pol_batch_no,
  gss_col1,
  gss_col2,
  gss_col3,
  gss_col4,
  gss_col5,
  gss_col6,
  gss_col7,
  gss_col8,
  gss_col9,
  gss_col10,
  gss_col11,
  gss_col12,
  gss_col13,
  gss_col14,
  gss_col15,
  gss_col16,
  gss_col17,
  gss_col18,
  gss_col19,
  gss_col20,
  gss_col21,
  gss_col22,
  gss_col23,
  gss_col24,
  gss_col25,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gss_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_generic_sec_spec') }}
ORDER BY gss_code, valid_from
