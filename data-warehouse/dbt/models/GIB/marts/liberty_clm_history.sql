-- source: stg_liberty_clm  pk: scl
SELECT
  scl,
  claim_no,
  policy,
  endno,
  insured,
  prop_id,
  ipucode,
  lossdt,
  advdate,
  outsgrs,
  pdtdgrs,
  incgrs,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY scl ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_liberty_clm') }}
ORDER BY scl, valid_from
