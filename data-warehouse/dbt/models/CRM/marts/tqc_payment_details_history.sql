-- source: stg_tqc_payment_details  pk: pmtd_code
SELECT
  pmtd_code,
  pmtd_party_code,
  pmtd_bbr_code,
  pmtd_cur_code,
  pmtd_account_no,
  pmtd_wef_date,
  pmtd_wet_date,
  pmtd_mpay_no,
  pmtd_dafault_channel,
  pmtd_modified_by,
  pmtd_modified_date,
  pmtd_created_date,
  pmtd_created_by,
  pmtd_iban_no,
  pmtd_swift_code,
  pmtd_vat_applicable,
  pmtd_commission_allowed,
  pmtd_credit_allowed,
  pmtd_commission_status_date,
  pmtd_commission_effective_date,
  pmtd_credit_limit,
  pmtd_tax_authority_code,
  pmtd_payment_terms,
  pmtd_payment_frequency,
  pmtd_payment_mode,
  pmtd_gl_account_number,
  pmtd_withholding_tax,
  pmtd_withholding_tax_applicable,
  pmtd_tpa_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pmtd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_payment_details') }}
ORDER BY pmtd_code, valid_from
