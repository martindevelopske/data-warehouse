-- source: stg_gin_pol_reasons_pend  pk: prfp_code
SELECT
  prfp_code,
  prfp_prs_code,
  prfp_pol_batch_no,
  prfp_pol_ren_endos_no,
  prfp_desc,
  prfp_trans_lvl,
  prfp_cmb_claim_no,
  prfp_vlt_code,
  prfp_reason_status,
  prfp_done_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY prfp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_pol_reasons_pend') }}
ORDER BY prfp_code, valid_from
