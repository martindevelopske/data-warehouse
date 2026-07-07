-- source: stg_gin_claim_xol_revisions  pk: cxr_code
SELECT
  cxr_code,
  cxr_eve_code,
  cxr_date,
  cxr_claim_no,
  cxr_ggt_trans_no,
  cxr_amount,
  cxr_change_amount,
  cxr_claim_year,
  cxr_gross_comp_ret_amount,
  cxr_authorized,
  cxr_authorized_by,
  cxr_scl_code,
  cxr_authorized_date,
  cxr_cur_code,
  cxr_recomputed,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cxr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_claim_xol_revisions') }}
ORDER BY cxr_code, valid_from
