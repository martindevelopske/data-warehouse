-- source: stg_fms_vouglmid2019audit  pk: vgl_no
SELECT
  vgl_no,
  vgl_btc_prd_period,
  vgl_btc_prd_brh_code,
  vgl_btc_prd_yer_year,
  vgl_btc_no,
  vgl_type,
  vgl_dt,
  vgl_status,
  vgl_description,
  vgl_ref,
  vgl_raised_by,
  vgl_raised_on,
  vgl_passed_by,
  vgl_passed_on,
  vgl_cur_code,
  vgl_currate,
  vgl_code,
  vgl_glife_cleanup,
  vgl_vgl_no,
  vgl_reposted,
  vgl_updated,
  new_vgl_no,
  old_vgl_no,
  vgl_itfc_trans_code,
  vgl_itfc_ref3,
  vgl_tb_ok,
  vgl_reversed,
  vgl_apportion_vgl_no,
  vgl_reversal_status,
  vgl_reversal_vgl_no,
  vgl_approved_by,
  vgl_approved_on,
  vgl_auto_apportion,
  vgl_ext_objectkey,
  vgl_ext_errmsg,
  vgl_ib_vgl_no,
  vgl_vouch_status,
  vgl_auth_by,
  vgl_reject_reason,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY vgl_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_fms_vouglmid2019audit') }}
ORDER BY vgl_no, valid_from
