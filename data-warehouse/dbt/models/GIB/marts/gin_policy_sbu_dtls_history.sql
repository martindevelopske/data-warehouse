-- source: stg_gin_policy_sbu_dtls  pk: pdl_code
SELECT
  pdl_code,
  pdl_pol_batch_no,
  pdl_unit_code,
  pdl_location_code,
  pdl_prepared_date,
  pdl_prepared_by,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pdl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_policy_sbu_dtls') }}
ORDER BY pdl_code, valid_from
