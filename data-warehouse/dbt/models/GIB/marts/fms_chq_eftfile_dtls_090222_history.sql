-- source: stg_fms_chq_eftfile_dtls_090222  pk: cef_no
SELECT
  cef_no,
  cef_cqr_no,
  cef_ref_no,
  cef_amount,
  cef_narrative,
  cef_bbr_ref_code,
  cef_bnk_account,
  cef_eft_data,
  cef_other_ref_no,
  cef_use_code,
  cef_itfc_ref3,
  cef_ref,
  cef_child_cqr_no,
  cef_iban_number,
  cef_acc_cur_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cef_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_fms_chq_eftfile_dtls_090222') }}
ORDER BY cef_no, valid_from
