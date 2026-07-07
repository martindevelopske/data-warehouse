-- source: stg_tqc_household_dtls  pk: hhd_id
SELECT
  hhd_id,
  hhd_hh_id,
  hhd_clnt_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY hhd_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_household_dtls') }}
ORDER BY hhd_id, valid_from
