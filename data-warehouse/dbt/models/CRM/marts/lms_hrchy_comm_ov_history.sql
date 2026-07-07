-- source: stg_lms_hrchy_comm_ov  pk: hco_code
SELECT
  hco_code,
  hco_opri_code,
  hco_rct_date,
  hco_from_div_head_agn_code,
  hco_to_div_head_agn_code,
  hco_from_rank,
  hco_to_rank,
  hco_amt,
  hco_ov_comm_rate,
  hco_ov_comm_amt,
  hco_wht_rate,
  hco_wht_amt,
  hco_ov_type,
  hco_dlt_code,
  hco_ci_code,
  hco_from_osd_id,
  hco_to_osd_id,
  hco_pndpo_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY hco_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_lms_hrchy_comm_ov') }}
ORDER BY hco_code, valid_from
