-- source: stg_smownerlinks  pk: ownerid
SELECT
  ownerid,
  ownertype,
  owneeid,
  owneetype,
  association_id_,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ownerid ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_smownerlinks') }}
ORDER BY ownerid, valid_from
