-- source: stg_gin_claim_recover_perils  pk: crper_code
SELECT
  crper_code,
  crper_clmr_code,
  crper_per_code,
  crper_reg_clmt_code,
  crper_reg_clmt_type,
  crper_amt,
  crper_per_pt_sht_desc,
  crper_type,
  crper_per_desc,
  crper_total_amount,
  crper_amt_bcur,
  crper_total_amount_bcur,
  crper_clmp_code,
  crper_vat_amt,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY crper_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_claim_recover_perils') }}
ORDER BY crper_code, valid_from
