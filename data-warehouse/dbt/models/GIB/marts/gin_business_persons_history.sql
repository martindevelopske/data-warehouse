-- source: stg_gin_business_persons  pk: bpn_code
SELECT
  bpn_code,
  bpn_id_no,
  bpn_address,
  bpn_tel,
  bpn_mobile_no,
  bpn_email,
  bpn_type,
  bpn_zip,
  bpn_town,
  bpn_cou_code,
  bpn_name,
  bpn_pin,
  bpn_bbr_code,
  bpn_bank_acc_no,
  bpn_bbr_swift_code,
  bpn_cld_code,
  bpn_reg_clmt_code,
  bpn_clnt_code,
  bpn_payee_type,
  bpn_pol_batch_no,
  bpn_activity_share,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bpn_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_business_persons') }}
ORDER BY bpn_code, valid_from
