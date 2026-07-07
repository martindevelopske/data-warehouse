-- source: stg_gin_xol_clms_vmlp_cessions  pk: xolvc_code
SELECT
  xolvc_code,
  xolvc_cmb_claim_no,
  xolvc_xoluc_code,
  xolvc_ipu_code,
  xolvc_prrd_code,
  xolvc_xas_code,
  xolvc_xolvm_code,
  xolvc_cession_pct,
  xolvc_ceded_si,
  xolvc_cur_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY xolvc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_xol_clms_vmlp_cessions') }}
ORDER BY xolvc_code, valid_from
