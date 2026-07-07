-- source: stg_gin_commission_clawbacks  pk: coc_code
SELECT
  coc_code,
  coc_agn_code,
  coc_date,
  coc_comm_amt,
  coc_whdtax_amt,
  coc_utilized,
  coc_paid,
  coc_trans_no_dr,
  coc_brn_code,
  coc_prepared_by,
  coc_authorized,
  coc_authorized_by,
  coc_authorize_date,
  coc_cr_mtran_no,
  coc_dr_mtran_no,
  coc_pol_batch_no,
  coc_cr_ref_no,
  coc_dr_ref_no,
  coc_whtx_rate,
  coc_net_comm,
  coc_checked,
  coc_cur_code,
  coc_act_type,
  coc_scl_code,
  coc_copdt_code,
  coc_remarks,
  coc_withdrawn,
  coc_withdraw_date,
  coc_withdrawn_by,
  coc_coppdt_code,
  coc_clawed_cop_code,
  coc_gen_cop_code,
  coc_rct_mtran_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY coc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_commission_clawbacks') }}
ORDER BY coc_code, valid_from
