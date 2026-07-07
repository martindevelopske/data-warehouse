-- source: stg_liberty_uw  pk: subcl
SELECT
  subcl,
  scl,
  policy,
  tob,
  trndate,
  endno,
  ipucode,
  prop_id,
  rskwef,
  rskwet,
  maxexposure,
  now_si,
  grsprem,
  insured,
  prp_dob,
  business,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY subcl ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_liberty_uw') }}
ORDER BY subcl, valid_from
