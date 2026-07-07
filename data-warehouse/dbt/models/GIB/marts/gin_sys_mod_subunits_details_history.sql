-- source: stg_gin_sys_mod_subunits_details  pk: gsmsd_code
SELECT
  gsmsd_code,
  gsmsd_gsms_code,
  gsmsd_name,
  gsmsd_prompt,
  gsmsd_type,
  gsmsd_order,
  gsmsd_parent,
  gsmsd_more_dtls_appl,
  gsmsd_more_dtls,
  gsmsd_root,
  gsmsd_more_dtls_required,
  gsmsd_query,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gsmsd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_sys_mod_subunits_details') }}
ORDER BY gsmsd_code, valid_from
