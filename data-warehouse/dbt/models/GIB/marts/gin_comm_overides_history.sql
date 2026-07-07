-- source: stg_gin_comm_overides  pk: cov_code
SELECT
  cov_code,
  cov_act_code,
  cov_trans_no,
  cov_comm_amt,
  cov_whtx_amt,
  cov_date,
  cov_ranking,
  cov_osd_code,
  cov_parent_osd_code,
  cov_drcr,
  cov_ov_on_ov_rate,
  cov_ov_on_ov_amt,
  cov_ov_on_ov_whtx,
  cov_ov_agn_code,
  cov_cur_code,
  cov_cr_mtran_no,
  cov_dr_mtran_no,
  cov_brn_code,
  cov_dr_ref_no,
  cov_cr_ref_no,
  cov_ov_rate,
  cov_agn_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cov_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_comm_overides') }}
ORDER BY cov_code, valid_from
