-- source: stg_tqc_client_aml_dtls  pk: caml_code
SELECT
  caml_code,
  caml_clnt_code,
  caml_trade_name,
  caml_reg_name,
  caml_cert_reg_no,
  caml_cert_reg_yr,
  caml_incorp_cou_code,
  caml_parent_cou_code,
  caml_sou_code,
  caml_created_by,
  caml_created_date,
  caml_updated_by,
  caml_updated_date,
  caml_id_type,
  caml_id_exp_dt,
  caml_citizen_cou_code,
  caml_nationality_cou_code,
  caml_pay_freq,
  caml_employed_status,
  caml_self_employed,
  caml_marital_status,
  caml_client_type,
  caml_account_type,
  caml_validation_status,
  caml_validation_date,
  caml_wlth_code,
  caml_ofac_eu_listed,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY caml_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_client_aml_dtls') }}
ORDER BY caml_code, valid_from
