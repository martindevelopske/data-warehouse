-- source: stg_ik_claim  pk: prp_sht_desc
SELECT
  prp_sht_desc,
  client,
  policy,
  pdt,
  claims,
  year,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY prp_sht_desc ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_ik_claim') }}
ORDER BY prp_sht_desc, valid_from
