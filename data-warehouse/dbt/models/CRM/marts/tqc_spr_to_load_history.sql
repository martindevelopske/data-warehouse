-- source: stg_tqc_spr_to_load  pk: sprshtdesc
SELECT
  sprshtdesc,
  name,
  sprpostal,
  sprphysical,
  sptcode,
  mobile,
  email,
  phone2,
  loaded,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sprshtdesc ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_spr_to_load') }}
ORDER BY sprshtdesc, valid_from
