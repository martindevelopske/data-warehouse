-- source: stg_gin_gl_transactions  pk: gltran_no
SELECT
  gltran_no,
  gltran_auth_date,
  gltran_dc,
  gltran_trnt_code,
  gltran_amount,
  gltran_gltran_acc,
  gltran_contra_acc,
  gltran_amount_bcur,
  gltran_usrname,
  gltran_tran_no,
  gltran_pol_policy_no,
  gltran_u_c_trans,
  gltran_claim_no,
  gltran_cur_code,
  gltran_cur_symbol,
  gltran_cur_rate,
  gltran_scl_code,
  gltran_pro_code,
  gltran_btr_trans_code,
  gltran_level,
  gltran_brn_code,
  gltran_type,
  gltran_posted,
  gltran_div_code,
  gltran_location_code,
  gltran_unit_code,
  gltran_pdl_code,
  reposted,
  gltran_description,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gltran_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_gl_transactions') }}
ORDER BY gltran_no, valid_from
