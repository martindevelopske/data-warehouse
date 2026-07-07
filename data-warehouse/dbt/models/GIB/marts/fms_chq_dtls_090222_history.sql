-- source: stg_fms_chq_dtls_090222  pk: cdt_no
SELECT
  cdt_no,
  cdt_cqr_no,
  cdt_amount,
  cdt_narrative,
  cdt_crt_acc_number,
  cdt_crt_acc_org_code,
  cdt_brh_code,
  cdt_dr_cr,
  cdt_fms_amount,
  cdt_fms_remarks,
  cdt_cdt_no,
  cdt_vatable,
  cdt_vat_rate,
  cdt_vat_amount,
  cdt_initial_amount,
  cdt_itfc_ref3,
  cdt_ccb_code,
  cdt_whtax_rate,
  cdt_wht_no,
  cdt_whtax_amount,
  cdt_whtax_applicable,
  cdt_esc_code,
  cdt_auto_apport,
  cdt_div_code,
  cdt_type,
  cdt_sbu_code,
  cdt_location_code,
  cdt_prod_code,
  cdt_prod_source,
  cdt_txg_id,
  cdt_tx_parent_no,
  cdt_ctd_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cdt_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_fms_chq_dtls_090222') }}
ORDER BY cdt_no, valid_from
