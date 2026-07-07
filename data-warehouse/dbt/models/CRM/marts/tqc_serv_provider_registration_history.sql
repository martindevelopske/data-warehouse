-- source: stg_tqc_serv_provider_registration  pk: spreg_code
SELECT
  spreg_code,
  spreg_spr_code,
  spreg_year,
  spreg_reg_no,
  spreg_wef,
  spreg_wet,
  spreg_accepted,
  spreg_grace_prd,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY spreg_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_serv_provider_registration') }}
ORDER BY spreg_code, valid_from
