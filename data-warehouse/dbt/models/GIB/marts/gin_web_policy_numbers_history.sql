-- source: stg_gin_web_policy_numbers  pk: wpoln_code
SELECT
  wpoln_code,
  wpoln_policy_no,
  wpoln_pro_code,
  wpoln_clnt_code,
  wpoln_wef,
  wpoln_wet,
  wpoln_created_at,
  wopln_agn_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY wpoln_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_policy_numbers') }}
ORDER BY wpoln_code, valid_from
