-- source: stg_med_transactions  pk: tran_id
SELECT
  tran_id,
  tran_number,
  tran_type,
  tran_date,
  tran_wef,
  tran_wet,
  tran_pol_id,
  tran_ref_no,
  tran_pdct_id,
  tran_un_year,
  tran_prepared_by,
  tran_date_prepared,
  tran_authorized_by,
  tran_date_authorized,
  tran_amount,
  tran_status,
  tran_activity,
  tran_dc,
  tran_control_acc,
  tran_balance,
  tran_net_amt,
  tran_cla_number,
  tran_narrations,
  tran_end_number,
  tran_act_code,
  tran_cur_code,
  tran_clnt_code,
  tran_tl,
  tran_sd,
  tran_whtx,
  tran_commission,
  tran_settlement,
  tran_brn_code,
  tran_reg_id,
  tran_origin,
  tran_agnt_code,
  tran_comm_payable,
  tran_comm_paid,
  tran_old,
  tran_phcfl,
  tran_sf_admin_fee,
  tran_authorized,
  tran_payee,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tran_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_med_transactions') }}
ORDER BY tran_id, valid_from
