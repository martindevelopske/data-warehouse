-- source: stg_smdependentlinks  pk: dependeeid
SELECT
  dependeeid,
  dependentid,
  dependenttype,
  dependeetype,
  association_id_,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY dependeeid ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_smdependentlinks') }}
ORDER BY dependeeid, valid_from
