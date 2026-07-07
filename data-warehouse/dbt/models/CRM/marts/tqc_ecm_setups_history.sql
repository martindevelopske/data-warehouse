-- source: stg_tqc_ecm_setups  pk: est_code
SELECT
  est_code,
  est_ecm_url,
  est_ecm_username,
  est_ecm_password,
  est_sys_code,
  est_root_folder,
  est_ecm_proxy_user,
  est_ecm_proxy_pword,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY est_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_ecm_setups') }}
ORDER BY est_code, valid_from
