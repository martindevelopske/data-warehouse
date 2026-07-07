-- source: stg_load_risks  pk: cnt
SELECT
  cnt,
  riskid,
  descn,
  clientno,
  wef,
  wet,
  policyno,
  cove,
  si,
  gp,
  renewal,
  a_prp_code,
  a_polin_code,
  a_batch_no,
  a_scl_code,
  a_covt_code,
  a_covt_sht_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cnt ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_load_risks') }}
ORDER BY cnt, valid_from
