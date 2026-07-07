-- source: stg_aon_mapped_client_policy  pk: aon_id
SELECT
  aon_id,
  prpcode,
  shtdesc,
  policy,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY aon_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_aon_mapped_client_policy') }}
ORDER BY aon_id, valid_from
