-- source: stg_gin_prop_taxes  pk: prtx_trac_scl_code
SELECT
  prtx_trac_scl_code,
  prtx_trac_trnt_code,
  prtx_alp_proposal_no,
  prtx_rate,
  prtx_amount,
  prtx_tl_lvl_code,
  prtx_rate_type,
  prtx_rate_desc,
  prtx_original_prem_rate,
  prtx_rate_change_remarks,
  prtx_change_done_by,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY prtx_trac_scl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_prop_taxes') }}
ORDER BY prtx_trac_scl_code, valid_from
