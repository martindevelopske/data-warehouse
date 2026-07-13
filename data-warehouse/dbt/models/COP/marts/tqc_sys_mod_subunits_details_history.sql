-- source: stg_tqc_sys_mod_subunits_details  pk: tsmsd_code
SELECT
  tsmsd_code,
  tsmsd_tsms_code,
  tsmsd_name,
  tsmsd_prompt,
  tsmsd_type,
  tsmsd_order,
  tsmsd_parent,
  tsmsd_more_dtls_appl,
  tsmsd_more_dtls,
  tsmsd_root,
  tsmsd_more_dtls_required,
  tsmsd_tmsc_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tsmsd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_sys_mod_subunits_details') }}
ORDER BY tsmsd_code, valid_from
