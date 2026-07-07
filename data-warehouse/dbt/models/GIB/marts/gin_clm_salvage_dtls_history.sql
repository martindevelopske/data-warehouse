-- source: stg_gin_clm_salvage_dtls  pk: csdt_code
SELECT
  csdt_code,
  csdt_csd_code,
  csdt_accessor_code,
  csdt_est_amount,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY csdt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_clm_salvage_dtls') }}
ORDER BY csdt_code, valid_from
