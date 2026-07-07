-- source: stg_tqc_c2bm_transactions  pk: c2bm_trans_code
SELECT
  c2bm_trans_code,
  c2bm_trans_id,
  c2bm_trans_type,
  c2bm_trans_time,
  c2bm_trans_amt,
  c2bm_trans_bussines_sht_code,
  c2bm_trans_billref_no,
  c2bm_trans_invoice_no,
  c2bm_trans_msisdn,
  c2bm_trans_orgaccountbal,
  c2bm_trans_validated,
  c2bm_trans_confirmed,
  c2bm_trans_kyc_firstname,
  c2bm_trans_kyc_middlename,
  c2bm_trans_kyc_lastname,
  c2bm_trans_status,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY c2bm_trans_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_c2bm_transactions') }}
ORDER BY c2bm_trans_code, valid_from
