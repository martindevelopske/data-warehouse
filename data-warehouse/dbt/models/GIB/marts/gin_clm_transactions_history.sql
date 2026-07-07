-- source: stg_gin_clm_transactions  pk: crev_rev_code
SELECT
  crev_rev_code,
  crev_rev_date,
  crev_rev_type,
  crev_per_pt_code,
  crev_per_pt_sht_desc,
  crev_peril_type,
  crev_reserve_amt,
  crev_cmb_claim_no,
  crev_acpr_code,
  crev_acpr_sht_desc,
  crev_outstanding_per_peril,
  crev_outstanding_per_claim,
  crev_remarks,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY crev_rev_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_clm_transactions') }}
ORDER BY crev_rev_code, valid_from
