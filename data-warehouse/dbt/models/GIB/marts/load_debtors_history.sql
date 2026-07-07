-- source: stg_load_debtors  pk: id
SELECT
  id,
  act_type,
  debtor_ac,
  trn_date,
  tran_ty,
  trn_no,
  policy_claim_number,
  client_code,
  gross_amount,
  s_duty,
  t_levy,
  o_extras,
  brok_comm,
  wh_tax,
  settled,
  net_due,
  a_mtran_tran_type,
  a_mtran_dc,
  a_mtran_client_type,
  a_mtran_client_code,
  a_trans_code,
  a_prp_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_load_debtors') }}
ORDER BY id, valid_from
