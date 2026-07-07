-- source: stg_tqc_client_temp  pk: cln_code
SELECT
  cln_code,
  cln_clnt_sht_desc,
  cln_clnt_name,
  cln_clnt_other_names,
  cln_clnt_postal_addrs,
  cln_clnt_physical_addrs,
  cln_clnt_tel,
  cln_clnt_tel2,
  cln_clnt_fax,
  cln_clnt_cntct_email_1,
  cln_clnt_id_reg_no,
  cln_clnt_dob,
  cln_loaded,
  cln_clnt_twn_code,
  clnt_old_sht_desc,
  cln_remarks,
  cln_clnt_type,
  cln_clnt_loaded,
  cln_clnt_remarks,
  cln_clnt_client_type,
  cln_clnt_pin,
  cln_clnt_bank_branch,
  cln_clnt_bank_acc_no,
  cln_clnt_sms_no,
  cln_clnt_channel,
  cln_clnt_org_branch,
  cln_clnt_perm_resi_addrs,
  cln_clnt_cur_resi_addrs,
  cln_clnt_whatsapp_no,
  cln_clnt_cif,
  cln_clnt_gender,
  cln_clnt_title,
  cln_clnt_nationality,
  cln_created_by,
  clnt_military_id,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cln_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_client_temp') }}
ORDER BY cln_code, valid_from
