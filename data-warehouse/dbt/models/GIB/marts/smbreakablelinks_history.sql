-- source: stg_smbreakablelinks  pk: lhstype
SELECT
  lhstype,
  lhsid,
  rhsid,
  rhstype,
  association_id_,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY lhstype ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_smbreakablelinks') }}
ORDER BY lhstype, valid_from
