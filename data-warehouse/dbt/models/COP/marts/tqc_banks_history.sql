-- source: stg_tqc_banks  pk: bnk_code
SELECT
  bnk_code,
  bnk_bank_name,
  bnk_remarks,
  bnk_sht_desc,
  bnk_ddr_code,
  dd_format_desc,
  bnk_forwarding_bnk_code,
  bnk_kba_code,
  bnk_dd_format,
  bnk_eft_supported,
  bnk_negotiated_bank,
  bnk_administration_charge,
  bnk_accnt_digit_no,
  bnk_class_type,
  bnk_logo,
  bnk_accnt_digit_no_2,
  bnk_accnt_digit_no_3,
  bnk_dd_supported,
  bnk_wef,
  bnk_wet,
  bnk_status,
  bnk_acc_max_no,
  bnk_acc_min_no,
  bnk_cou_code,
  bnk_org_code,
  bnk_ddi_charge,
  bnk_parent_code,
  bnk_sort_code,
  bnk_pesalink_allowed,
  bnk_is_forwarding_bnk,
  bnk_fetched_from_aims,
  bnk_created_by,
  bnk_created_date,
  bnk_modified_by,
  bnk_modified_date,
  bnk_phy_address,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bnk_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_banks') }}
ORDER BY bnk_code, valid_from
