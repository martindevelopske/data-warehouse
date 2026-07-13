-- source: stg_tmp_reprocessed_sms  pk: rps_pol_code
SELECT
  rps_pol_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rps_pol_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tmp_reprocessed_sms') }}
ORDER BY rps_pol_code, valid_from
