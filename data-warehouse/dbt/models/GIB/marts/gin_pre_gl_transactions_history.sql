-- source: stg_gin_pre_gl_transactions  pk: pgltran_no
SELECT
  pgltran_no,
  pgltran_auth_date,
  pgltran_dc,
  pgltran_trnt_code,
  pgltran_amount,
  pgltran_pgltran_acc,
  pgltran_contra_acc,
  pgltran_amount_bcur,
  pgltran_usrname,
  pgltran_tran_no,
  pgltran_pol_policy_no,
  pgltran_u_c_trans,
  pgltran_claim_no,
  pgltran_cur_code,
  pgltran_cur_symbol,
  pgltran_cur_rate,
  pgltran_scl_code,
  pgltran_pro_code,
  pgltran_btr_trans_code,
  pgltran_level,
  pgltran_brn_code,
  pgltran_type,
  pgltran_pdp_code,
  pgltran_posted,
  pgltran_div_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pgltran_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_pre_gl_transactions') }}
ORDER BY pgltran_no, valid_from
