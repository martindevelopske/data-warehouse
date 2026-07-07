-- source: stg_gin_subcl_sec_perdtls  pk: sspd_code
SELECT
  sspd_code,
  sspd_ssp_code,
  sspd_loss_type,
  sspd_excess_type,
  sspd_excess,
  sspd_excess_min,
  sspd_excess_max,
  sspd_claim_excess_type,
  sspd_claim_excess,
  sspd_claim_excess_min,
  sspd_claim_excess_max,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sspd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_subcl_sec_perdtls') }}
ORDER BY sspd_code, valid_from
