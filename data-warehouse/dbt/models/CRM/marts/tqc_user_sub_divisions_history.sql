-- source: stg_tqc_user_sub_divisions  pk: ussd_code
SELECT
  ussd_code,
  ussd_sdiv_code,
  ussd_usd_code,
  ussd_default,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ussd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_user_sub_divisions') }}
ORDER BY ussd_code, valid_from
