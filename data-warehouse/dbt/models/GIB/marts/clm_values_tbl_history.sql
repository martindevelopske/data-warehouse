-- source: stg_clm_values_tbl  pk: claim_no
SELECT
  claim_no,
  policyno,
  risk_id,
  curr,
  revisedte,
  rvsdamt,
  paiddate,
  paidamt,
  rcvrydte,
  rcvryamt,
  excessdte,
  excessamt,
  salvgdte,
  salvgamt,
  cmb_claim_status,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY claim_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_clm_values_tbl') }}
ORDER BY claim_no, valid_from
