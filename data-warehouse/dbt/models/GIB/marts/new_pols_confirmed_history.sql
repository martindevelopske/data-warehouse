-- source: stg_new_pols_confirmed  pk: pol
SELECT
  pol,
  pro,
  p1,
  p2,
  p3,
  p4,
  p5,
  p6,
  p7,
  p8,
  p9,
  p10,
  p11,
  p12,
  p13,
  p14,
  p15,
  prp,
  prp_sht_desc,
  polclient,
  maxdt,
  typ,
  yr,
  sno,
  prefix,
  bra,
  new_pol,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pol ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_new_pols_confirmed') }}
ORDER BY pol, valid_from
