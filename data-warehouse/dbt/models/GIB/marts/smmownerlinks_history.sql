-- source: stg_smmownerlinks  pk: mownerid
SELECT
  mownerid,
  mownertype,
  mowneeid,
  mowneetype,
  association_id_,
  association_remarks_,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mownerid ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_smmownerlinks') }}
ORDER BY mownerid, valid_from
