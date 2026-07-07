-- source: stg_gin_pol_excess_values20192409  pk: excpv_code
SELECT
  excpv_code,
  excpv_exc_code,
  excpv_pol_batch_no,
  excpv_value,
  excpv_itm_no,
  excpv_narration,
  excpv_ipu_code,
  excpv_qr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY excpv_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_pol_excess_values20192409') }}
ORDER BY excpv_code, valid_from
