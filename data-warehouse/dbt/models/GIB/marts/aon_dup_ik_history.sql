-- source: stg_aon_dup_ik  pk: source
SELECT
  source,
  aon_client_id,
  prp_code,
  prp_sht_desc,
  prp_surname,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY source ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_aon_dup_ik') }}
ORDER BY source, valid_from
