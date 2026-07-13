-- source: stg_fms_sl_acct_master  pk: sam_code
SELECT
  sam_code,
  sam_sht_desc,
  sam_name,
  sam_org_code,
  sam_acc_number,
  sam_tel_no,
  sam_postal_address,
  sam_physical_address,
  sam_email,
  sam_pin_no,
  sam_vat_no,
  sam_bbr_code,
  sam_bnk_account_no,
  sam_active,
  sam_payment_method,
  sam_staff_no,
  sam_wh_tax_rate,
  sam_wh_vat_rate,
  sam_vat_applicable,
  sam_vat_applicable_acct,
  sam_foreign,
  sam_wht_applicable,
  sam_wht_applicable_acct,
  sam_rltd_prty,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sam_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_fms_sl_acct_master') }}
ORDER BY sam_code, valid_from
