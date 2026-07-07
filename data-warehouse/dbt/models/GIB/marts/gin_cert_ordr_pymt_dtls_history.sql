-- source: stg_gin_cert_ordr_pymt_dtls  pk: copd_code
SELECT
  copd_code,
  copd_date,
  copd_copv_code,
  copd_amount,
  copd_payee,
  copd_authorized,
  copd_authorized_by,
  copd_authorized_date,
  copd_chq_no,
  copd_chq_amount,
  copd_chq_date,
  copd_chq_auth_by,
  copd_remarks,
  copd_spr_code,
  copd_ggt_trans_no,
  copd_payable,
  copd_vat_amount,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY copd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_cert_ordr_pymt_dtls') }}
ORDER BY copd_code, valid_from
