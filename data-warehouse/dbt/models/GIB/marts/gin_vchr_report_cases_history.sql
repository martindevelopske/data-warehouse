-- source: stg_gin_vchr_report_cases  pk: vchrc_cmb_claim_no
SELECT
  vchrc_cmb_claim_no,
  vchrc_voucher_no,
  vchrc_claimant_code,
  vchrc_cor_code,
  vchrc_case_no,
  vchrc_amount,
  vchrc_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY vchrc_cmb_claim_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_vchr_report_cases') }}
ORDER BY vchrc_cmb_claim_no, valid_from
