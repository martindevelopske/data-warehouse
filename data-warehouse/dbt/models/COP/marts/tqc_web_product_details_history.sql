-- source: stg_tqc_web_product_details  pk: twpd_clnt_code
SELECT
  twpd_clnt_code,
  twpd_twp_code,
  twpd_usr_code,
  twpd_username,
  twpd_dr_limit,
  twpd_cr_limit,
  twpd_policy_use,
  twpd_endos_use,
  twpd_clna_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY twpd_clnt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_web_product_details') }}
ORDER BY twpd_clnt_code, valid_from
