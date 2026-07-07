-- source: stg_gin_xol_uw_cessions  pk: xoluc_code
SELECT
  xoluc_code,
  xoluc_ipu_code,
  xoluc_prrd_code,
  xoluc_xas_code,
  xoluc_xolvm_code,
  xoluc_comp_own_amnt,
  xoluc_prem_rate,
  xoluc_premium,
  xoluc_cession_pct,
  xoluc_proft_comm_disc,
  xoluc_pol_batch_no,
  xoluc_ggt_trans_no,
  xoluc_xolcg_code,
  xoluc_xolor_code,
  xoluc_proft_comm_rate,
  xoluc_ceded_si,
  xoluc_cur_code,
  xoluc_excess_si,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY xoluc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_xol_uw_cessions') }}
ORDER BY xoluc_code, valid_from
