-- source: stg_gin_clm_memos  pk: clmemo_code
SELECT
  clmemo_code,
  clmemo_date,
  clmemo_cmb_claim_no,
  clmemo_subject,
  clmemo_reg_clmt_code,
  clmemo_your_claim_no,
  clmemo_claimant_type,
  clmemo_claimant,
  clmemo_address,
  clmemo_comments,
  clmemo_comem_code,
  clmemo_appl_lvl,
  clmemo_authorized,
  clmemo_pol_policy_no,
  clmemo_cc_list,
  clmemo_pol_batch_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY clmemo_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_clm_memos') }}
ORDER BY clmemo_code, valid_from
