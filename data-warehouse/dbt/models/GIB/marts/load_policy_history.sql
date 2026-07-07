-- source: stg_load_policy  pk: policy
SELECT
  policy,
  iyr,
  poltyp,
  agent,
  stat,
  newpdt,
  a_pol_agnt_agent_code,
  a_pol_brn_code,
  a_pol_brn_sht_desc,
  a_pol_pro_code,
  a_pol_prp,
  endoseno,
  pol_no,
  client_pol,
  batchno,
  polwef,
  polwet,
  uwyr,
  inceptdt,
  curcode,
  sysmbol,
  prevbatch,
  coverfrom,
  coverto,
  effectivedt,
  currate,
  coins,
  coinsleader,
  poststat,
  auth,
  bind,
  renwable,
  loaded,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY policy ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_load_policy') }}
ORDER BY policy, valid_from
